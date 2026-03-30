package com.user;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ComplaintDao {
    private static final String DATABASE_NAME = "complaintdb";
    private static final String DB_URL = "jdbc:mysql://localhost:3306/" + DATABASE_NAME + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_URL_NO_DB = "jdbc:mysql://localhost:3306/?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "12345";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            initializeDatabase();
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL JDBC driver not found", e);
        }
    }

    private static void initializeDatabase() {
        String createDbSql = "CREATE DATABASE IF NOT EXISTS " + DATABASE_NAME;
        String createUsersTableSql = "CREATE TABLE IF NOT EXISTS " + DATABASE_NAME + ".users ("
                + "id INT AUTO_INCREMENT PRIMARY KEY, "
                + "username VARCHAR(50) UNIQUE NOT NULL, "
                + "password_hash VARCHAR(255) NOT NULL, "
                + "role VARCHAR(20) NOT NULL DEFAULT 'User', "
                + "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP"
                + ")";

        String createComplaintsTableSql = "CREATE TABLE IF NOT EXISTS " + DATABASE_NAME + ".complaints ("
                + "id INT AUTO_INCREMENT PRIMARY KEY, "
                + "user_name VARCHAR(100) NOT NULL, "
                + "email VARCHAR(100), "
                + "subject VARCHAR(200) NOT NULL, "
                + "description TEXT NOT NULL, "
                + "status VARCHAR(50) DEFAULT 'Open', "
                + "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, "
                + "updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, "
                + "user_id INT, "
                + "FOREIGN KEY (user_id) REFERENCES " + DATABASE_NAME + ".users(id) ON DELETE CASCADE"
                + ")";
                
        String checkAdminSql = "SELECT COUNT(*) FROM " + DATABASE_NAME + ".users WHERE username = 'admin'";
        String insertAdminSql = "INSERT INTO " + DATABASE_NAME + ".users (username, password_hash, role) VALUES ('admin', '$2a$10$btolEYHUl3hmm34QA/.yneATZI4GjUXTXjoVNFAAqnyoLI7UpERFO', 'Admin')";
        String updateAdminSql = "UPDATE " + DATABASE_NAME + ".users SET password_hash = '$2a$10$btolEYHUl3hmm34QA/.yneATZI4GjUXTXjoVNFAAqnyoLI7UpERFO' WHERE username = 'admin'";

        try (Connection con = DriverManager.getConnection(DB_URL_NO_DB, DB_USER, DB_PASSWORD);
             java.sql.Statement stmt = con.createStatement()) {
            stmt.executeUpdate(createDbSql);
            // Must create users table first before complaints table for the FK
            stmt.executeUpdate(createUsersTableSql);
            stmt.executeUpdate(createComplaintsTableSql);
            
            // Migration for existing installations that didn't have user_id
            try {
                stmt.executeUpdate("ALTER TABLE " + DATABASE_NAME + ".complaints ADD COLUMN user_id INT");
                stmt.executeUpdate("ALTER TABLE " + DATABASE_NAME + ".complaints ADD FOREIGN KEY (user_id) REFERENCES " + DATABASE_NAME + ".users(id) ON DELETE CASCADE");
            } catch (SQLException e) {
                // Column likely already exists, ignore
            }
            
            // Check if admin exists, insert if missing, or update to fix old bad hashes
            try (ResultSet rs = stmt.executeQuery(checkAdminSql)) {
                if (rs.next() && rs.getInt(1) == 0) {
                    stmt.executeUpdate(insertAdminSql);
                } else {
                    stmt.executeUpdate(updateAdminSql);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Failed to initialize database/table", e);
        }
    }

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }

    public List<Complaint> getAllComplaints() {
        String sql = "SELECT id, user_name, email, subject, description, status, created_at, updated_at, user_id FROM complaints ORDER BY created_at DESC";
        List<Complaint> complaints = new ArrayList<>();

        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Complaint c = new Complaint();
                c.setId(rs.getInt("id"));
                c.setUserName(rs.getString("user_name"));
                c.setEmail(rs.getString("email"));
                c.setSubject(rs.getString("subject"));
                c.setDescription(rs.getString("description"));
                c.setStatus(rs.getString("status"));
                c.setCreatedAt(rs.getTimestamp("created_at"));
                c.setUpdatedAt(rs.getTimestamp("updated_at"));
                c.setUserId(rs.getInt("user_id"));
                complaints.add(c);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error fetching complaints", e);
        }
        return complaints;
    }

    public boolean insertComplaint(Complaint complaint) {
        String sql = "INSERT INTO complaints (user_name, email, subject, description, status, user_id) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, complaint.getUserName());
            ps.setString(2, complaint.getEmail());
            ps.setString(3, complaint.getSubject());
            ps.setString(4, complaint.getDescription());
            ps.setString(5, complaint.getStatus() != null ? complaint.getStatus() : "Open");
            ps.setInt(6, complaint.getUserId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Error inserting complaint", e);
        }
    }

    public boolean updateComplaintStatus(int id, String status) {
        String sql = "UPDATE complaints SET status = ? WHERE id = ?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Error updating complaint status", e);
        }
    }

    public Complaint getComplaintById(int id) {
        String sql = "SELECT id, user_name, email, subject, description, status, created_at, updated_at, user_id FROM complaints WHERE id = ?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Complaint c = new Complaint();
                    c.setId(rs.getInt("id"));
                    c.setUserName(rs.getString("user_name"));
                    c.setEmail(rs.getString("email"));
                    c.setSubject(rs.getString("subject"));
                    c.setDescription(rs.getString("description"));
                    c.setStatus(rs.getString("status"));
                    c.setCreatedAt(rs.getTimestamp("created_at"));
                    c.setUpdatedAt(rs.getTimestamp("updated_at"));
                    c.setUserId(rs.getInt("user_id"));
                    return c;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error retrieving complaint", e);
        }
        return null;
    }

    public List<Complaint> getComplaintsByUserId(int userId) {
        String sql = "SELECT id, user_name, email, subject, description, status, created_at, updated_at, user_id FROM complaints WHERE user_id = ? ORDER BY created_at DESC";
        List<Complaint> complaints = new ArrayList<>();

        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Complaint c = new Complaint();
                    c.setId(rs.getInt("id"));
                    c.setUserName(rs.getString("user_name"));
                    c.setEmail(rs.getString("email"));
                    c.setSubject(rs.getString("subject"));
                    c.setDescription(rs.getString("description"));
                    c.setStatus(rs.getString("status"));
                    c.setCreatedAt(rs.getTimestamp("created_at"));
                    c.setUpdatedAt(rs.getTimestamp("updated_at"));
                    c.setUserId(rs.getInt("user_id"));
                    complaints.add(c);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error fetching user complaints", e);
        }
        return complaints;
    }
}
