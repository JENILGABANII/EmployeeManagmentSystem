package com.servlet;

import com.Dbconnection.Dbconnection;
import com.Services.EmailServices;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.UUID;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");

        if (email == null || email.trim().isEmpty()) {
            response.sendRedirect("forgot-password.jsp?error=empty");
            return;
        }

        try (Connection conn = Dbconnection.getconnection()) {
            if (conn == null) {
                response.sendRedirect("forgot-password.jsp?error=db");
                return;
            }

            String checkSql = "SELECT id, name FROM employees WHERE email = ?";
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setString(1, email);
            ResultSet rs = checkStmt.executeQuery();

            if (!rs.next()) {
                System.out.println("Email not found: " + email);
                response.sendRedirect("forgot-password.jsp?error=notfound");
                return;
            }

            String userName = rs.getString("name");
            System.out.println("User found: " + userName);


            String token = UUID.randomUUID().toString();

            // Insert new token (valid for 15 minutes)
            String insertSql = "INSERT INTO password_resets (email, token, expires_at) VALUES (?, ?, DATE_ADD(NOW(), INTERVAL 15 MINUTE))";
            PreparedStatement insertStmt = conn.prepareStatement(insertSql);
            insertStmt.setString(1, email);
            insertStmt.setString(2, token);
            insertStmt.executeUpdate();

            // Generate reset URL
            String baseUrl = request.getRequestURL().toString()
                    .replace(request.getServletPath(), "");
            String resetUrl = baseUrl + "/reset-password.jsp?token=" + token;

            System.out.println("Reset URL: " + resetUrl);

            // Send email
            boolean emailSent = EmailServices.sendResetEmail(email, resetUrl);

            if (emailSent) {
                System.out.println("Reset email sent successfully to: " + email);
                response.sendRedirect("forgot-password.jsp?success=1");
            } else {
                System.err.println("Failed to send email to: " + email);
                response.sendRedirect("forgot-password.jsp?error=emailfail");
            }

        } catch (Exception e) {
            System.err.println("Forgot password error: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("forgot-password.jsp?error=server");
        }
    }
}