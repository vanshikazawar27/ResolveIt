package com.user;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import org.mindrot.jbcrypt.BCrypt;

public class DBTest {
    public static void main(String[] args) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/complaintdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC", "root", "12345");
        
        System.out.println("Connected to DB");
        PreparedStatement ps = con.prepareStatement("SELECT username, password_hash FROM users");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            String u = rs.getString(1);
            String h = rs.getString(2);
            System.out.println("User: " + u + ", Hash: " + h);
            if (u.equals("admin")) {
                System.out.println("Admin check admin123: " + BCrypt.checkpw("admin123", h));
            } else {
                // If it's the test user they just created
                System.out.println("Hash length: " + h.length());
            }
        }
        con.close();
    }
}
