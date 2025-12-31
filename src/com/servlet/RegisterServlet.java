package com.servlet;

import com.dao.EmployeeDao;
import com.emp.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/registerServlet")
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String department = request.getParameter("department");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // Safe derivation for name if null/empty (prevents NPE)
        if (name == null || name.trim().isEmpty()) {
            if (email != null && email.contains("@")) {
                String tempName = email.substring(0, email.indexOf("@")).replace(".", " ").replace("_", " ").trim();
                name = tempName.isEmpty() ? "New User" : (tempName.substring(0, 1).toUpperCase() + tempName.substring(1));
            } else {
                name = "New User";
            }
        }

        // Full validation (added name check)
        if (name == null || name.trim().isEmpty() ||
                email == null || email.trim().isEmpty() ||
                password == null || password.trim().isEmpty() ||
                department == null || department.trim().isEmpty() ||
                phone == null || phone.trim().isEmpty() ||
                address == null || address.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        Employee employee = new Employee();
        employee.setName(name.trim()); // Safe: name now guaranteed non-null
        employee.setEmail(email.trim().toLowerCase());
        employee.setPassword(password); // TODO: Hash in production!
        employee.setDepartment(department.trim());
        employee.setPhone(phone.trim());
        employee.setAddress(address.trim());
        employee.setRole("EMPLOYEE");

        try {
            EmployeeDao.registerEmployee(employee);
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        } catch (SQLException e) {
            String errorMsg = "Registration failed.";
            if (e.getMessage().contains("Duplicate entry")) {
                errorMsg = "Email already exists. Please use a different email.";
            } else {
                errorMsg += " Database error: " + e.getMessage();
                e.printStackTrace();
            }
            request.setAttribute("error", errorMsg);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}