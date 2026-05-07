package com.ecommerce.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    // Standard XAMPP Settings
    // Port 3306 is standard
    private static final String URL = "jdbc:mysql://localhost:3306/ecommerce_db";

    // XAMPP Default Username
    private static final String USER = "root";

    // XAMPP Default Password (Leave this empty by default!)
    private static final String PASS = "";

    public static Connection getConnection() {
        Connection con = null;
        try {
            // Load the driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Connect
            con = DriverManager.getConnection(URL, USER, PASS);
            System.out.println("Database Connected Successfully!"); // Good for debugging
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Database Connection Failed! Check password.");
        }
        return con;
    }
}
