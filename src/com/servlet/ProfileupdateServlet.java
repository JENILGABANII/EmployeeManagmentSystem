package com.servlet;

import com.Dbconnection.Dbconnection;
import com.dao.EmployeeDao;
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

@WebServlet("/updateProfile")
public class ProfileupdateServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Employee employee = (Employee) session.getAttribute("employee");
        if (employee == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        String name = req.getParameter("name").trim();
        String phone = req.getParameter("phone") != null ? req.getParameter("phone").trim() : "";
        String address = req.getParameter("address") != null ? req.getParameter("address").trim() : "";
        String email = employee.getEmail();  // Not editable

        String message = "";
        boolean success = false;

        if (name == null || name.isEmpty() || name.length() < 2) {
            message = "Name is required and must be at least 2 characters.";
        } else {
            try (Connection connection = Dbconnection.getconnection();
                 PreparedStatement preparedStatement = connection.prepareStatement("UPDATE employees SET name = ?, phone = ?, address = ? WHERE email = ?")) {
                preparedStatement.setString(1, name);
                preparedStatement.setString(2, phone.isEmpty() ? null : phone);
                preparedStatement.setString(3, address.isEmpty() ? null : address);
                preparedStatement.setString(4, email);
                int rows = preparedStatement.executeUpdate();
                System.out.println("Profile update rows: " + rows + " for " + email);  // Log

                if (rows > 0) {

                    Employee updatedEmp = EmployeeDao.validateEmployee(email, employee.getPassword());
                    if (updatedEmp != null) {
                        session.setAttribute("employee", updatedEmp);
                        success = true;
                        message = "Profile updated successfully!";
                    } else {
                        message = "Update succeeded but reload failed.";
                    }
                } else {
                    message = "No changes made (no matching record).";
                }
            } catch (SQLException e) {
                message = "Database error: " + e.getMessage();
                e.printStackTrace();
            }
        }
        session.setAttribute("profileMessage", message);
        session.setAttribute("profileSuccess", success);
        resp.sendRedirect(req.getContextPath() + "/profile.jsp");
    }
}