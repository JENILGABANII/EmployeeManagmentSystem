package com.servlet.AdminServlet;

import com.Dbconnection.Dbconnection;
import com.emp.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;

@WebServlet("/rejectLeave")
public class RejectLeaveServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Employee adminEmployee = (Employee) session.getAttribute("adminEmployee");
        if (adminEmployee == null) {
            // Fallback to employee if adminEmployee not set
            adminEmployee = (Employee) session.getAttribute("employee");
        }
        if (adminEmployee == null || !"ADMIN".equals(adminEmployee.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        int leaveId = Integer.parseInt(req.getParameter("leaveId"));
        String notes = req.getParameter("notes") != null ? req.getParameter("notes").trim() : "";

        String message = "";
        boolean success = false;

        try {
            Connection conn = Dbconnection.getconnection();
            String sql = "UPDATE leave_applications SET status = 'Rejected', approved_date = ?, approved_by = ?, notes = ? WHERE id = ? AND status = 'Pending'";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setTimestamp(1, new Timestamp(System.currentTimeMillis()));
            pstmt.setString(2, adminEmployee.getName());  // Store admin name as string
            pstmt.setString(3, notes.isEmpty() ? null : notes);
            pstmt.setInt(4, leaveId);

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                success = true;
                message = "Leave application rejected successfully!";
            } else {
                message = "Leave not found or already processed.";
            }
            pstmt.close();
            conn.close();
        } catch (SQLException e) {
            message = "Database error: " + e.getMessage();
            e.printStackTrace();
        }

        session.setAttribute("adminMessage", message);
        session.setAttribute("adminSuccess", success);
        resp.sendRedirect(req.getContextPath() + "/admin-leaves");
    }
}