package com.servlet.AttendenceServlet;

import com.Dbconnection.Dbconnection;
import com.emp.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/attendance")
public class AttendanceServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Employee user = (Employee) session.getAttribute("employee");
        if (user == null || (!"EMPLOYEE".equals(user.getRole()) && !"ADMIN".equals(user.getRole()))) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        boolean isAdmin = "ADMIN".equals(user.getRole());
        req.setAttribute("isAdmin", isAdmin);
        req.setAttribute("user", user);

        // Fetch today's date
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String today = sdf.format(new Date());

        // Check if today is off day (2nd/4th Sat, Sun)
        if (isOffDay(today)) {
            req.setAttribute("offDayMessage", "Today is an off day (2nd/4th Saturday or Sunday). No attendance marking required.");
        }

        // For employee: Check if attendance marked today
        if (!isAdmin) {
            boolean markedToday = isAttendanceMarked(user.getId(), today);
            req.setAttribute("markedToday", markedToday);
        }

        // Fetch history - for both admin and employee, fetch all (no date filter for full history)
        List<Map<String, Object>> history = fetchAttendanceHistory(user.getId(), null, isAdmin);
        req.setAttribute("history", history);

        // For admin: Fetch all employees if no date filter
        if (isAdmin) {
            List<Employee> allEmployees = fetchAllEmployees();
            req.setAttribute("allEmployees", allEmployees);
        }

        req.getRequestDispatcher("/attendance.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Employee user = (Employee) session.getAttribute("employee");
        if (user == null || !"EMPLOYEE".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String dateStr = req.getParameter("attendance_date");
        String status = req.getParameter("status");
        String notes = req.getParameter("notes");

        if (dateStr == null || status == null || isOffDay(dateStr)) {
            session.setAttribute("errorMessage", "Invalid date or off day. Cannot mark attendance.");
            resp.sendRedirect(req.getContextPath() + "/attendance");
            return;
        }

        // Prevent duplicate
        if (isAttendanceMarked(user.getId(), dateStr)) {
            session.setAttribute("errorMessage", "Attendance already marked for this date.");
            resp.sendRedirect(req.getContextPath() + "/attendance");
            return;
        }

        // Save to DB
        boolean success = saveAttendance(user.getId(), dateStr, status, notes);
        if (success) {
            session.setAttribute("successMessage", "Attendance marked successfully!");
        } else {
            session.setAttribute("errorMessage", "Failed to mark attendance.");
        }
        resp.sendRedirect(req.getContextPath() + "/attendance");
    }

    private boolean isOffDay(String dateStr) {
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date date = sdf.parse(dateStr);
            java.util.Calendar cal = java.util.Calendar.getInstance();
            cal.setTime(date);
            int dayOfWeek = cal.get(java.util.Calendar.DAY_OF_WEEK);
            int weekOfMonth = ((cal.get(java.util.Calendar.DAY_OF_MONTH) - 1) / 7) + 1;

            // Sunday
            if (dayOfWeek == java.util.Calendar.SUNDAY) return true;
            // 2nd or 4th Saturday
            if (dayOfWeek == java.util.Calendar.SATURDAY && (weekOfMonth == 2 || weekOfMonth == 4)) return true;
        } catch (Exception e) {
            // Invalid date
        }
        return false;
    }

    private boolean isAttendanceMarked(int employeeId, String dateStr) {
        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement("SELECT id FROM attendance WHERE employee_id = ? AND attendance_date = ?")) {
            pstmt.setInt(1, employeeId);
            pstmt.setString(2, dateStr);
            return pstmt.executeQuery().next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private boolean saveAttendance(int employeeId, String dateStr, String status, String notes) {
        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement("INSERT INTO attendance (employee_id, attendance_date, status, notes) VALUES (?, ?, ?, ?)")) {
            pstmt.setInt(1, employeeId);
            pstmt.setString(2, dateStr);
            pstmt.setString(3, status);
            pstmt.setString(4, notes != null ? notes.trim() : null);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private List<Map<String, Object>> fetchAttendanceHistory(int employeeId, String filterDate, boolean isAdmin) {
        List<Map<String, Object>> history = new ArrayList<>();
        String baseSql = "SELECT a.*, e.name as emp_name, e.email FROM attendance a JOIN employees e ON a.employee_id = e.id %s ORDER BY a.attendance_date DESC LIMIT 50";
        String whereClause = isAdmin ? "WHERE e.role = 'EMPLOYEE'" : "WHERE a.employee_id = ?";
        String dateFilter = filterDate != null ? "AND a.attendance_date = '" + filterDate + "'" : "";
        String sql = String.format(baseSql, whereClause + " " + dateFilter);

        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            if (!isAdmin) {
                pstmt.setInt(1, employeeId);
            }
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("id", rs.getInt("id"));
                row.put("empId", rs.getInt("employee_id"));
                row.put("empName", rs.getString("emp_name"));
                row.put("email", rs.getString("email"));
                row.put("date", rs.getDate("attendance_date"));
                row.put("status", rs.getString("status"));
                row.put("notes", rs.getString("notes"));
                row.put("createdAt", rs.getTimestamp("created_at"));
                history.add(row);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return history;
    }

    private List<Employee> fetchAllEmployees() {
        List<Employee> employees = new ArrayList<>();
        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement("SELECT id, name, email, department FROM employees WHERE role = 'EMPLOYEE' ORDER BY name")) {
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Employee emp = new Employee();
                emp.setId(rs.getInt("id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setDepartment(rs.getString("department"));
                employees.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return employees;
    }
}