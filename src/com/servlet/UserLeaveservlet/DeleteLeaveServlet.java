package com.servlet.UserLeaveservlet;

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

@WebServlet("/deleteLeave")
public class DeleteLeaveServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Employee employee = (Employee) session.getAttribute("employee");
        if (employee == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        int leaveId = Integer.parseInt(req.getParameter("leaveId"));

        String message = "";
        boolean success = false;

        try {
            Connection conn = Dbconnection.getconnection();
            String sql = "DELETE FROM leave_applications WHERE id = ? AND employee_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, leaveId);
            pstmt.setInt(2, employee.getId());

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                success = true;
                message = "Leave application deleted successfully!";
            } else {
                message = "Leave not found or already deleted.";
            }
            pstmt.close();
            conn.close();
        } catch (SQLException e) {
            message = "Database error: " + e.getMessage();
            e.printStackTrace();
        }

        session.setAttribute("leaveMessage", message);
        session.setAttribute("leaveSuccess", success);
        resp.sendRedirect(req.getContextPath() + "/leaves.jsp");
    }
}