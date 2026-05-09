package com.mypackage.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getConnection(){
        Connection conn = null;
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/inventory_webapp", "root", "");
        }catch(Exception e){
            System.out.println("Database connection failed: " + e.getMessage());
            e.printStackTrace();
        }
        if (conn == null) {
            System.out.println("Warning: Returned null connection from DBConnection.getConnection()");
        }
        return conn;
    }
}
