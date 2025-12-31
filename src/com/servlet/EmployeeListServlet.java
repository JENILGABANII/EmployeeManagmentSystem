package com.servlet;

import com.emp.Employee;
import jakarta.servlet.http.HttpServlet;

import java.sql.*;

public class EmployeeListServlet extends HttpServlet {

    private static final String url = "jdbc:mysql://localhost:3306/employee_db";  // Your DB name (e.g., employee_db)
    private static final String username = "root";  // Your MySQL username
    private static final String password = "6677";  // Your MySQL password (empty if none)

    public static void registerEmployee(Employee employee) throws SQLException {
        String sql = "INSERT INTO employees (name, email, password, department, role, phone, address) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(url, username, password);
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            // Set all 7 placeholders in order
            pstmt.setString(1, employee.getName());
            pstmt.setString(2, employee.getEmail());
            pstmt.setString(3, employee.getPassword());  // TODO: Hash in production
            pstmt.setString(4, employee.getDepartment());
            pstmt.setString(5, employee.getRole());
            pstmt.setString(6, employee.getPhone());  // FIXED: Now inserts phone
            pstmt.setString(7, employee.getAddress());  // FIXED: Now inserts address

            int rowsAffected = pstmt.executeUpdate();
            if (rowsAffected > 0) {
                // Retrieve generated ID
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    employee.setId(generatedKeys.getInt(1));
                }
                System.out.println("Employee registered: ID=" + employee.getId() + ", Name=" + employee.getName() +
                        ", Phone=" + employee.getPhone() + ", Address=" + employee.getAddress());  // Debug log
            } else {
                throw new SQLException("No rows inserted - registration failed.");
            }
        } catch (SQLException e) {
            System.err.println("DAO Registration Error: " + e.getMessage());  // Log for debugging
            e.printStackTrace();
            throw e;  // Re-throw to servlet
        }
    }
}