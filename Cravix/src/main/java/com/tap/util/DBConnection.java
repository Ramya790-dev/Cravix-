package com.tap.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL = getConfig("CRAVIX_DB_URL", "jdbc:mysql://localhost:3306/cravix");
    private static final String USER = getConfig("CRAVIX_DB_USER", "root");
    private static final String PASSWORD = getConfig("CRAVIX_DB_PASSWORD", "Ramya@790");

    public static Connection getConnection() {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con =
                    DriverManager.getConnection(URL, USER, PASSWORD);

            System.out.println("Database Connected Successfully");

            return con;

        } catch (Exception e) {

            System.out.println("Database Connection Failed");

            e.printStackTrace();

            return null;
        }
    }


// Test method
public static void main(String[] args) {
    Connection con = getConnection();

    if (con != null) {
        System.out.println("Connection Successful!");
    } else {
        System.out.println("Connection Failed!");
    }
}

    private static String getConfig(String key, String defaultValue) {
        String systemValue = System.getProperty(key);
        if (systemValue != null && !systemValue.isBlank()) {
            return systemValue;
        }

        String envValue = System.getenv(key);
        if (envValue != null && !envValue.isBlank()) {
            return envValue;
        }

        return defaultValue;
    }
}
