package com.servlet.AdminServlet;

import com.Dbconnection.Dbconnection;
import com.emp.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin-leaves")
public class AdminLeavesServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Employee adminEmployee = (Employee) session.getAttribute("adminEmployee");
        if (adminEmployee == null) {
            // Fallback to employee if adminEmployee not set
            adminEmployee = (Employee) session.getAttribute("employee");
            if (adminEmployee == null || !"ADMIN".equalsIgnoreCase(adminEmployee.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }
        }

        // Forward to admin-leaves.jsp if authenticated as admin
        req.getRequestDispatcher("/admin-leaves.jsp").forward(req, resp);
    }
}