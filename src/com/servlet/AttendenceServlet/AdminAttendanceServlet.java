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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/adminAttendance")
public class AdminAttendanceServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Employee user = (Employee) session.getAttribute("employee");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Fetch all attendance history from DB (LEFT JOIN to handle missing employee details)
        List<Map<String, Object>> history = fetchAllAttendanceHistory();
        req.setAttribute("history", history);

        // Fetch all employees for filtering dropdown (optional, but keeps it for UX)
        List<Employee> allEmployees = fetchAllEmployees();
        req.setAttribute("allEmployees", allEmployees);

        req.setAttribute("user", user);
        req.getRequestDispatcher("/adminAttendance.jsp").forward(req, resp);
    }

    private List<Map<String, Object>> fetchAllAttendanceHistory() {
        List<Map<String, Object>> history = new ArrayList<>();
        // Updated: LEFT JOIN to show all attendance even if employee missing; no role filter
        String sql = "SELECT a.*, e.name as emp_name, e.email FROM attendance a LEFT JOIN employees e ON a.employee_id = e.id ORDER BY a.attendance_date DESC LIMIT 100";

        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("id", rs.getInt("id"));
                row.put("empId", rs.getInt("employee_id"));
                row.put("empName", rs.getString("emp_name"));  // Null-safe in JSP
                row.put("email", rs.getString("email"));       // Null-safe in JSP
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
             PreparedStatement pstmt = conn.prepareStatement("SELECT id, name, email, department FROM employees ORDER BY name")) {  // Removed role filter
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