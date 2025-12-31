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

@WebServlet("/updateEmployee")
public class UpdateServlet extends HttpServlet {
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
            Employee emp = EmployeeDao.getEmployeeById(id);  // Static call
            if (emp == null) {
                request.setAttribute("error", "Employee not found");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }
            request.setAttribute("employee", emp);
            request.getRequestDispatcher("/updateEmployee.jsp").forward(request, response);
        } catch (NumberFormatException | SQLException e) {
            request.setAttribute("error", "Error retrieving employee: " + e.getMessage());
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
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String department = request.getParameter("department");
            String role = request.getParameter("role");
            Employee updatedEmployee = new Employee();
            updatedEmployee.setId(id);
            updatedEmployee.setName(name);
            updatedEmployee.setEmail(email);
            updatedEmployee.setPassword(password);
            updatedEmployee.setDepartment(department);
            updatedEmployee.setRole(role != null ? role : "EMPLOYEE");
            updatedEmployee.setPhone(request.getParameter("phone") != null ? request.getParameter("phone") : "");  // Added phone
            updatedEmployee.setAddress(request.getParameter("address") != null ? request.getParameter("address") : "");  // Added address
            EmployeeDao.updateEmployee(updatedEmployee);  // Static call
            response.sendRedirect(request.getContextPath() + "/adminPanel");
        } catch (NumberFormatException | SQLException e) {
            request.setAttribute("error", "Error updating employee: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}