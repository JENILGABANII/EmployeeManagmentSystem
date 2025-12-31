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

@WebServlet("/deleteEmployee")
public class DeleteEmployeeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Employee employee = (session != null) ? (Employee) session.getAttribute("employee") : null;
        if (employee == null || !"ADMIN".equals(employee.getRole())) {
            request.setAttribute("error", "Unauthorized access: Admin privileges required");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            EmployeeDao.deleteEmployee(id);
            response.sendRedirect(request.getContextPath() + "/adminPanel");
        } catch (Exception e) {
            request.setAttribute("error", "Error deleting employee: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}