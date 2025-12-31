package com.dao;

import com.emp.Employee;
import com.Dbconnection.Dbconnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDao {

    public static void registerEmployee(Employee employee) throws SQLException {
        String sql = "INSERT INTO employees (name, email, password, department, role, phone, address) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            pstmt.setString(1, employee.getName());
            pstmt.setString(2, employee.getEmail());
            pstmt.setString(3, employee.getPassword());  // TODO: Hash in production
            pstmt.setString(4, employee.getDepartment());
            pstmt.setString(5, employee.getRole());
            pstmt.setString(6, employee.getPhone());  // FIXED: Now inserts phone
            pstmt.setString(7, employee.getAddress());  // FIXED: Now inserts address

            int rowsAffected = pstmt.executeUpdate();
            if (rowsAffected > 0) {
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
            System.err.println("DAO Registration Error: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
    }

    public static List<Employee> getAllEmployees() throws SQLException {
        List<Employee> employees = new ArrayList<>();
        String sql = "SELECT * FROM employees ORDER BY id DESC";  // Sort by newest first (optional)

        try (Connection conn = Dbconnection.getconnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Employee employee = new Employee();
                employee.setId(rs.getInt("id"));
                employee.setName(rs.getString("name"));
                employee.setEmail(rs.getString("email"));
                employee.setPassword(rs.getString("password"));  // Note: Avoid exposing passwords in production
                employee.setDepartment(rs.getString("department"));
                employee.setRole(rs.getString("role"));
                employee.setPhone(rs.getString("phone"));
                employee.setAddress(rs.getString("address"));

                employees.add(employee);
            }

            System.out.println("Retrieved " + employees.size() + " employees.");  // Debug log
            return employees;
        } catch (SQLException e) {
            System.err.println("DAO Error in getAllEmployees: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
    }
    public static Employee validateEmployee(String email, String password) {
        // Explicitly SELECT profile_pic
        String sql = "SELECT id, name, email, password, department, role, phone, address, profile_pic FROM employees WHERE email = ? AND password = ?";
        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, email);
            pstmt.setString(2, password);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                Employee emp = new Employee();
                emp.setId(rs.getInt("id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setPassword(rs.getString("password"));
                emp.setDepartment(rs.getString("department"));
                emp.setRole(rs.getString("role"));
                emp.setPhone(rs.getString("phone"));
                emp.setAddress(rs.getString("address"));
                // Fixed: Set default if DB null
                String pic = rs.getString("profile_pic");
                emp.setProfilePic((pic != null) ? pic : "default-avatar.jpg");
                System.out.println("Login loaded profile_pic: " + emp.getProfilePic() + " for " + email);
                return emp;
            } else {
                System.out.println("No employee found for login: " + email);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("DAO login error for " + email + ": " + e.getMessage());
        }
        return null;
    }

    public static Employee getEmployeeById(int id) throws SQLException {
        String sql = "SELECT * FROM employees WHERE id = ?";

        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Employee employee = new Employee();
                    employee.setId(rs.getInt("id"));
                    employee.setName(rs.getString("name"));
                    employee.setEmail(rs.getString("email"));
                    employee.setPassword(rs.getString("password"));  // Note: Avoid exposing passwords in production
                    employee.setDepartment(rs.getString("department"));
                    employee.setRole(rs.getString("role"));
                    employee.setPhone(rs.getString("phone"));
                    employee.setAddress(rs.getString("address"));

                    System.out.println("Employee fetched by ID: " + id + ", Name: " + employee.getName());  // Debug log
                    return employee;
                }
            }

            System.out.println("Employee not found for ID: " + id);  // Debug log
            return null;
        } catch (SQLException e) {
            System.err.println("DAO Error in getEmployeeById: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
    }

    public static void updateEmployee(Employee employee) throws SQLException {
        if (employee.getId() <= 0) {
            throw new SQLException("Invalid employee ID for update.");
        }

        String sql = "UPDATE employees SET name = ?, email = ?, password = ?, department = ?, role = ?, phone = ?, address = ? WHERE id = ?";

        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, employee.getName());
            pstmt.setString(2, employee.getEmail());
            pstmt.setString(3, employee.getPassword());  // TODO: Hash in production
            pstmt.setString(4, employee.getDepartment());
            pstmt.setString(5, employee.getRole());
            pstmt.setString(6, employee.getPhone());
            pstmt.setString(7, employee.getAddress());
            pstmt.setInt(8, employee.getId());

            int rowsAffected = pstmt.executeUpdate();
            if (rowsAffected > 0) {
                System.out.println("Employee updated: ID=" + employee.getId() + ", Name=" + employee.getName());  // Debug log
            } else {
                throw new SQLException("No rows updated - employee not found or no changes.");
            }
        } catch (SQLException e) {
            System.err.println("DAO Update Error: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
    }

    public static void deleteEmployee(int id) throws SQLException {
        String sql = "DELETE FROM employees WHERE id = ?";
        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            int rowsAffected = pstmt.executeUpdate();
            if (rowsAffected > 0) {
                System.out.println("Employee deleted: ID=" + id);
            } else {
                throw new SQLException("Error while deleting employee. No rows affected.");
            }
        } catch (SQLException e) {
            System.err.println("DAO Delete Error: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
    }
    public static Timestamp getLastLoginTime(String email) {
        String sql = "SELECT last_login FROM employees WHERE email = ?";
        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next() && rs.getTimestamp("last_login") != null) {
                return rs.getTimestamp("last_login");
            }
        } catch (SQLException e) {
            System.err.println("Error fetching last login: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }
    public static void getProfilePic(){
        String sql = "Update profile_pic FROM employees WHERE id = ?";
    }
}

