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

@WebServlet("/applyLeave")
public class applyLeaveServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/leaves.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Employee employee = (Employee) session.getAttribute("employee");
        if (employee == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String leaveType = req.getParameter("leaveType").trim();
        String fromDateStr = req.getParameter("fromDate");
        String toDateStr = req.getParameter("toDate");
        String reason = req.getParameter("reason").trim();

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

                long durationDays = ChronoUnit.DAYS.between(
                        LocalDate.parse(fromDateStr),
                        LocalDate.parse(toDateStr)
                ) + 1;
                if (durationDays <= 0) {
                    message = "To Date must be greater than or equal to From Date.";
                } else {
                    Connection connection= Dbconnection.getconnection();
                    String sql = "INSERT INTO leave_applications (employee_id, leave_type, from_date, to_date, duration, reason, status) VALUES (?, ?, ?, ?, ?, ?, 'Pending')";
                    PreparedStatement preparedStatement = connection.prepareStatement(sql);
                    preparedStatement.setInt(1, employee.getId());
                    preparedStatement.setString(2, leaveType);
                    preparedStatement.setDate(3, fromDate);
                    preparedStatement.setDate(4, toDate);
                    preparedStatement.setInt(5, (int) durationDays);
                    preparedStatement.setString(6, reason);
                    int rows = preparedStatement.executeUpdate();
                    if (rows > 0) {
                        success = true;
                        message = "Leave application submitted successfully! It is now pending admin approval.";
                    } else {
                        message = "Failed to submit leave application. Please try again.";
                    }
                    preparedStatement.close();
                    connection.close();
                }
            } catch (SQLException e) {
                message = "Database error: " + e.getMessage();
                e.printStackTrace();
            } catch (Exception e) {
                message = "Invalid date format. Please use YYYY-MM-DD.";
                e.printStackTrace();
            }
        }
        session.setAttribute("leaveMessage", message);
        session.setAttribute("leaveSuccess", success);

        resp.sendRedirect(req.getContextPath() + "/leaves.jsp");
    }
}