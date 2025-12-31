package com.Dbconnection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Dbconnection {
    private static final String url = "jdbc:mysql://localhost:3306/employee_db";
    private static final String username = "root";
    private static final String password = "6677";

    public static Connection getconnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(url, username, password);
        } catch (Exception e) {
            throw new SQLException("Driver is not found", e);
        }
    }
}