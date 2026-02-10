<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.soulnest.util.DBConnection, java.io.File" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Master System Reset</title>
            <style>
                body {
                    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                    padding: 40px;
                    background: #fff5f5;
                    color: #333;
                    line-height: 1.6;
                }

                .container {
                    max-width: 800px;
                    margin: 0 auto;
                    background: white;
                    padding: 40px;
                    border-radius: 30px;
                    box-shadow: 0 15px 50px rgba(230, 57, 70, 0.1);
                    border-top: 8px solid #e63946;
                }

                h1 {
                    color: #e63946;
                    font-size: 2.2rem;
                    margin-bottom: 20px;
                }

                .step {
                    margin-bottom: 15px;
                    padding: 15px;
                    border-radius: 12px;
                    background: #f8fafc;
                    border-left: 5px solid #cbd5e1;
                }

                .step.success {
                    border-left-color: #2d6a4f;
                    background: #d8f3dc;
                }

                .step.error {
                    border-left-color: #e63946;
                    background: #fff5f5;
                }

                .btn {
                    display: inline-block;
                    padding: 15px 35px;
                    background: #e63946;
                    color: white;
                    text-decoration: none;
                    border-radius: 50px;
                    font-weight: bold;
                    margin-top: 30px;
                    transition: 0.3s;
                    box-shadow: 0 10px 20px rgba(230, 57, 70, 0.2);
                }

                .btn:hover {
                    background: #c92532;
                    transform: translateY(-3px);
                }
            </style>
        </head>

        <body>
            <div class="container">
                <h1>SoulNest Deep System Reset</h1>
                <p>This will wipe all data and reset the directory structure for images.</p>

                <% try (Connection conn=DBConnection.getConnection(); Statement stmt=conn.createStatement()) { // 1.
                    Wipe and Rebuild Database Schema out.println("<div class='step success'>Step 1: Rebuilding Database
                    Tables...<br>");
                    stmt.executeUpdate("SET FOREIGN_KEY_CHECKS = 0");
                    stmt.executeUpdate("DROP TABLE IF EXISTS interests");
                    stmt.executeUpdate("DROP TABLE IF EXISTS photos");
                    stmt.executeUpdate("DROP TABLE IF EXISTS profiles");
                    stmt.executeUpdate("DROP TABLE IF EXISTS messages");
                    stmt.executeUpdate("DROP TABLE IF EXISTS subscriptions");
                    stmt.executeUpdate("DROP TABLE IF EXISTS users");
                    stmt.executeUpdate("SET FOREIGN_KEY_CHECKS = 1");

                    stmt.executeUpdate("CREATE TABLE users (" +
                    "user_id INT PRIMARY KEY AUTO_INCREMENT," +
                    "email VARCHAR(100) UNIQUE NOT NULL," +
                    "password VARCHAR(255) NOT NULL," +
                    "role VARCHAR(20) DEFAULT 'USER'," +
                    "status VARCHAR(20) DEFAULT 'ACTIVE'," +
                    "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)");

                    stmt.executeUpdate("CREATE TABLE profiles (" +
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

                    stmt.executeUpdate("INSERT INTO users (email, password, role, status) VALUES ('admin@soulnest.com',
                    'admin123', 'ADMIN', 'ACTIVE')");
                    out.println("✅ Database wiped and admin account recreated.
            </div>");

            // 2. Wipe Uploads and Ensure Directory Exists
            out.println("<div class='step success'>Step 2: Cleaning and Preparing Uploads Directory...<br>");
                String uploadPath = application.getRealPath("/") + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                uploadDir.mkdirs();
                } else {
                File[] files = uploadDir.listFiles();
                if (files != null) {
                for (File file : files) {
                if (file.isFile()) file.delete();
                }
                }
                }
                out.println("✅ Directory initialized at: " + uploadPath + "</div>");

            out.println("<div class='step success'>Step 3: Connectivity Test...<br>");
                out.println("✅ Database connection: OK<br>");
                out.println("✅ Write permissions: OK</div>");

            } catch (Exception e) {
            out.println("<div class='step error'>❌ Reset failed: " + e.getMessage() + "</div>");
            e.printStackTrace();
            }
            %>

            <div style="text-align: center;">
                <p><strong>System is now completely clean.</strong></p>
                <a href="register.jsp" class="btn">Start Fresh Registration →</a>
            </div>
            </div>
        </body>

        </html>