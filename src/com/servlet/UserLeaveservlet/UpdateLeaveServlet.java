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
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

@WebServlet("/updateLeave")
public class UpdateLeaveServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Employee employee = (Employee) session.getAttribute("employee");
        if (employee == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        int leaveId = Integer.parseInt(request.getParameter("leaveId"));
        String leaveType = request.getParameter("leaveType").trim();
        String fromDateStr = request.getParameter("fromDate");
        String toDateStr = request.getParameter("toDate");
        String reason = request.getParameter("reason").trim();

        String message = "";
        boolean success = false;

        if (leaveType == null || leaveType.isEmpty()) {
            message = "Leave type is required.";
        } else if (fromDateStr == null || fromDateStr.isEmpty() || toDateStr == null || toDateStr.isEmpty()) {
            message = "Dates are required.";
        } else if (reason == null || reason.isEmpty() || reason.length() < 10) {
            message = "Reason is required and must be at least 10 characters.";
        } else {
            try {
                Date fromDate = Date.valueOf(fromDateStr);
                Date toDate = Date.valueOf(toDateStr);
                long durationDays = ChronoUnit.DAYS.between(LocalDate.parse(fromDateStr), LocalDate.parse(toDateStr)) + 1;
                if (durationDays <= 0) {
                    message = "To Date must be greater than or equal to From Date.";
                } else {
                    Connection connection = Dbconnection.getconnection();
                    String sql = "UPDATE leave_applications SET leave_type = ?, from_date = ?, to_date = ?, duration = ?, reason = ? WHERE id = ? AND employee_id = ?";
                    PreparedStatement preparedStatement =connection.prepareStatement(sql);
                    preparedStatement.setString(1, leaveType);
                    preparedStatement.setDate(2, fromDate);
                    preparedStatement.setDate(3, toDate);
                    preparedStatement.setInt(4, (int) durationDays);
                    preparedStatement.setString(5, reason);
                    preparedStatement.setInt(6, leaveId);
                    preparedStatement.setInt(7, employee.getId());

                    int rows = preparedStatement.executeUpdate();
                    if (rows > 0) {
                        success = true;
                        message = "Leave application updated successfully!";
                    } else {
                        message = "No changes made or leave not found.";
                    }
                    preparedStatement.close();
                    connection.close();
                }
            } catch (SQLException e) {
                message = "Database error: " + e.getMessage();
                e.printStackTrace();
            } catch (Exception e) {
                message = "Invalid date format.";
                e.printStackTrace();
            }
        }
        session.setAttribute("leaveMessage", message);
        session.setAttribute("leaveSuccess", success);
        response.sendRedirect(request.getContextPath() + "/leaves.jsp");
    }
}