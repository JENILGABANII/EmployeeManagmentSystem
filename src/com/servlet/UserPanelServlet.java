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
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

@WebServlet("/userPanel")
public class UserPanelServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);  // Check existing session only
        Employee employee = (session != null) ? (Employee) session.getAttribute("employee") : null;
        if (employee == null || !"EMPLOYEE".equals(employee.getRole())) {  // Fixed: Uppercase "EMPLOYEE"
            request.setAttribute("error", "Unauthorized access: Employee privileges required");
            request.getRequestDispatcher("/error.jsp").forward(request, response);  // Fixed: Full path
            return;
        }
        try {
            List<Employee> employees = EmployeeDao.getAllEmployees();
            request.setAttribute("employees", employees);
            request.setAttribute("employee", employee);  // Added: Set current employee
            request.setAttribute("currentDate", new Date());  // Fixed: No space in key
            request.getRequestDispatcher("/userPanel.jsp").forward(request, response);  // Fixed: Full path
        } catch (SQLException e) {  // Fixed: Specific exception
            request.setAttribute("error", "Error retrieving employee details: " + e.getMessage());  // Fixed: Message
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}