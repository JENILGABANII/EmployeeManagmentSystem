package com.servlet.AdminServlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.Date;
import com.Dbconnection.Dbconnection;
import com.emp.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Employee adminEmployee = (Employee) session.getAttribute("adminEmployee");

        if (adminEmployee == null) {
            adminEmployee = (Employee) session.getAttribute("employee");
            if (adminEmployee == null || !"ADMIN".equalsIgnoreCase(adminEmployee.getRole())) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
        }

        request.setAttribute("adminEmployee", adminEmployee);

        // Fetch dashboard stats from database
        int totalEmployees = 0;
        int totalLeaves = 0;
        int pendingLeaves = 0;
        int todayAttendance = 0;

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = Dbconnection.getconnection();

            // Total Employees (excluding admins)
            pstmt = conn.prepareStatement("SELECT COUNT(*) FROM employees WHERE role = 'EMPLOYEE'");
            rs = pstmt.executeQuery();
            if (rs.next()) {
                totalEmployees = rs.getInt(1);
            }
            rs.close();
            pstmt.close();

            // Total Leaves
            pstmt = conn.prepareStatement("SELECT COUNT(*) FROM leave_applications");
            rs = pstmt.executeQuery();
            if (rs.next()) {
                totalLeaves = rs.getInt(1);
            }
            rs.close();
            pstmt.close();

            // Pending Leaves
            pstmt = conn.prepareStatement("SELECT COUNT(*) FROM leave_applications WHERE status = 'Pending'");
            rs = pstmt.executeQuery();
            if (rs.next()) {
                pendingLeaves = rs.getInt(1);
            }
            rs.close();
            pstmt.close();

            // Today's Attendance
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            String today = sdf.format(new Date());
            pstmt = conn.prepareStatement("SELECT COUNT(*) FROM attendance WHERE attendance_date = ?");
            pstmt.setString(1, today);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                todayAttendance = rs.getInt(1);
            }
            rs.close();
            pstmt.close();

        } catch (SQLException e) {
            e.printStackTrace();
            // In production, handle error gracefully, e.g., log and show error page
        } finally {
            if (rs != null) {
                try { rs.close(); } catch (SQLException ignore) {}
            }
            if (pstmt != null) {
                try { pstmt.close(); } catch (SQLException ignore) {}
            }
            if (conn != null) {
                try { conn.close(); } catch (SQLException ignore) {}
            }
        }

        request.setAttribute("totalEmployees", totalEmployees);
        request.setAttribute("totalLeaves", totalLeaves);
        request.setAttribute("pendingLeaves", pendingLeaves);
        request.setAttribute("todayAttendance", todayAttendance);

        // Forward to the JSP
        request.getRequestDispatcher("/adminDashboard.jsp").forward(request, response);
    }
}