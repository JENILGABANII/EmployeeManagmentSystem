package com.servlet.AdminServlet;

import com.dao.EmployeeDao;
import com.emp.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/adminPanel")
public class AdminPanelServlet extends HttpServlet {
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
            List<Employee> employees = EmployeeDao.getAllEmployees();
            request.setAttribute("employees", employees);
            request.getRequestDispatcher("/adminpanel.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error retrieving employee list: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Employee employee = (session != null) ? (Employee) session.getAttribute("employee") : null;
        if (employee == null || !"ADMIN".equals(employee.getRole())) {
            request.setAttribute("error", "Unauthorized access: Admin privileges required");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
            return;
        }
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String department = request.getParameter("department");
        String role = request.getParameter("role");

        Employee employee1 = new Employee();
        employee1.setName(name);
        employee1.setEmail(email);
        employee1.setPassword(password);
        employee1.setDepartment(department);
        employee1.setRole(role != null ? role : "EMPLOYEE");
        employee1.setPhone("");  // Default empty for admin add
        employee1.setAddress("");  // Default empty for admin add
        try {
            EmployeeDao.registerEmployee(employee1);
            response.sendRedirect(request.getContextPath() + "/adminPanel");
        } catch (Exception e) {
            request.setAttribute("error", "Error adding employee: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}