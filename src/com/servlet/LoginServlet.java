package com.servlet;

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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        Employee employee = EmployeeDao.validateEmployee(email, password);
        if (employee != null) {
            HttpSession session = request.getSession();
            session.setAttribute("employee", employee);

            // Update last_login timestamp
            try (Connection conn = com.Dbconnection.Dbconnection.getconnection();
                 PreparedStatement updateStmt = conn.prepareStatement("UPDATE employees SET last_login = NOW() WHERE email = ?")) {
                updateStmt.setString(1, email);
                updateStmt.executeUpdate();
            } catch (SQLException e) {
                e.printStackTrace(); // Log error but don't block login
            }

            if ("ADMIN".equals(employee.getRole())) {
                response.sendRedirect(request.getContextPath() + "/adminDashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/userPanel.jsp");
            }
        } else {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}