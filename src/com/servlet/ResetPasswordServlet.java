package com.servlet;

import com.Dbconnection.Dbconnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String token = request.getParameter("token");
        String newPassword = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword"); // Added for match check

        if (newPassword == null || newPassword.length() < 8 || !newPassword.equals(confirmPassword)) {
            response.sendRedirect("reset-password.jsp?error=weak&token=" + token);
            return;
        }

        try (Connection conn = Dbconnection.getconnection()) {
            if (conn == null) {
                response.sendRedirect("reset-password.jsp?error=db&token=" + token);
                return;
            }

            // Check if token is valid and not expired
            String tokenSql = "SELECT email FROM password_resets WHERE token = ? AND expires_at > NOW()";
            PreparedStatement preparedStatement = conn.prepareStatement(tokenSql);
            preparedStatement.setString(1, token);
            ResultSet rs = preparedStatement.executeQuery();

            if (!rs.next()) {
                System.out.println("Invalid or expired token: " + token);
                response.sendRedirect("reset-password.jsp?error=invalid");
                return;
            }

            String email = rs.getString("email");
            System.out.println("Valid token for email: " + email);

            // Verify email exists in employees BEFORE update
            String checkEmailSql = "SELECT COUNT(*) as cnt FROM employees WHERE email = ?";
            PreparedStatement checkStmt = conn.prepareStatement(checkEmailSql);
            checkStmt.setString(1, email);
            ResultSet checkRs = checkStmt.executeQuery();
            checkRs.next();
            int empCount = checkRs.getInt("cnt");
            System.out.println("Employee count for email '" + email + "': " + empCount);
            if (empCount == 0) {
                System.err.println("ERROR: No employee found for email: " + email);
                response.sendRedirect("reset-password.jsp?error=no-user&token=" + token);
                return;
            }

            // Store plain password (no BCrypt)
            String updateSql = "UPDATE employees SET password = ? WHERE email = ?";
            PreparedStatement updateStmt = conn.prepareStatement(updateSql);
            updateStmt.setString(1, newPassword); // Plain text
            updateStmt.setString(2, email);
            int updated = updateStmt.executeUpdate();
            System.out.println("Update rows affected for email '" + email + "': " + updated);

            if (updated > 0) {
                // Delete used token
                String deleteSql = "DELETE FROM password_resets WHERE token = ?";
                PreparedStatement deleteStmt = conn.prepareStatement(deleteSql);
                deleteStmt.setString(1, token);
                deleteStmt.executeUpdate();

                System.out.println("Password reset successful for: " + email);
                response.sendRedirect("login.jsp?reset=success");
            } else {
                System.err.println("Update failed despite email existing: " + email);
                response.sendRedirect("reset-password.jsp?error=update&token=" + token);
            }

        } catch (Exception e) {
            System.err.println("Reset password error: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("reset-password.jsp?error=server&token=" + token);
        }
    }
}