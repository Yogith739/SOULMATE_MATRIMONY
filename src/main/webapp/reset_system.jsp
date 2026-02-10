<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.soulnest.util.DBConnection" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Full Database Rebuild</title>
        </head>

        <body>
            <div style="padding:2rem; font-family:sans-serif;">
                <% try(Connection c=DBConnection.getConnection(); Statement s=c.createStatement()) { out.println("<p>
                    Dropping all old tables...</p>");
                    s.executeUpdate("SET FOREIGN_KEY_CHECKS = 0");
                    s.executeUpdate("DROP TABLE IF EXISTS interests");
                    s.executeUpdate("DROP TABLE IF EXISTS photos");
                    s.executeUpdate("DROP TABLE IF EXISTS profiles");
                    s.executeUpdate("DROP TABLE IF EXISTS users");
                    s.executeUpdate("SET FOREIGN_KEY_CHECKS = 1");

                    out.println("<p>Rebuilding Users table...</p>");
                    s.executeUpdate("CREATE TABLE users (" +
                    "user_id INT PRIMARY KEY AUTO_INCREMENT," +
                    "email VARCHAR(100) UNIQUE NOT NULL," +
                    "password VARCHAR(255) NOT NULL," +
                    "role VARCHAR(20) DEFAULT 'USER'," +
                    "status VARCHAR(20) DEFAULT 'ACTIVE'," +
                    "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)");

                    out.println("<p>Rebuilding Profiles table...</p>");
                    s.executeUpdate("CREATE TABLE profiles (" +
                    "profile_id INT PRIMARY KEY AUTO_INCREMENT," +
                    "user_id INT NOT NULL UNIQUE," +
                    "full_name VARCHAR(100) NOT NULL," +
                    "gender VARCHAR(20)," +
                    "dob DATE," +
                    "religion VARCHAR(50)," +
                    "caste VARCHAR(50)," +
                    "mother_tongue VARCHAR(50)," +
                    "education VARCHAR(100)," +
                    "occupation VARCHAR(100)," +
                    "city VARCHAR(50)," +
                    "state VARCHAR(50)," +
                    "country VARCHAR(50) DEFAULT 'India'," +
                    "profile_created_by VARCHAR(50) DEFAULT 'Self'," +
                    "about_me TEXT," +
                    "profile_photo VARCHAR(255)," +
                    "phone_number VARCHAR(15)," +
                    "is_verified BOOLEAN DEFAULT FALSE," +
                    "FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE)");

                    out.println("<p>Adding Admin account (Plain Text Password)...</p>");
                    PreparedStatement ps = c.prepareStatement("INSERT INTO users (email, password, role, status) VALUES
                    (?, ?, 'ADMIN', 'ACTIVE')");
                    ps.setString(1, "admin@soulnest.com");
                    ps.setString(2, "admin123");
                    ps.executeUpdate();

                    out.println("<h2 style='color:green;'>✅ DATABASE FULLY REBUILT!</h2>");
                    out.println("<p>Passwords are now stored in PLAIN TEXT as you requested.</p>");
                    } catch(Exception ex) {
                    out.println("<h2 style='color:red;'>❌ Reset failed: " + ex.getMessage() + "</h2>");
                    }
                    %>
                    <br>
                    <a href="register.jsp"
                        style="display:inline-block; padding:10px 20px; background:#e53e3e; color:white; text-decoration:none; border-radius:5px;">Go
                        to Registration</a>
            </div>
        </body>

        </html>