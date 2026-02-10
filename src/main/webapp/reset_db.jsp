<%@ page import="java.sql.*" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Reset Database</title>
        <style>
            body {
                font-family: sans-serif;
                padding: 20px;
                line-height: 1.6;
            }

            .success {
                color: green;
                font-weight: bold;
            }

            .error {
                color: red;
                font-weight: bold;
            }

            .log {
                background: #f4f4f4;
                padding: 10px;
                border: 1px solid #ddd;
                max-height: 400px;
                overflow-y: auto;
                font-family: monospace;
            }
        </style>
    </head>

    <body>
        <h2>Database Reset Tool</h2>
        <div class="log">
            <% String url="jdbc:mysql://localhost:3306/" ; String user="root" ; String pass="root" ; String[]
                sqlCommands={ "DROP DATABASE IF EXISTS soulnest_dbb" , "CREATE DATABASE soulnest_dbb"
                , "USE soulnest_dbb"
                , "CREATE TABLE users (user_id INT PRIMARY KEY AUTO_INCREMENT, email VARCHAR(100) UNIQUE NOT NULL, password VARCHAR(255) NOT NULL, role ENUM('USER', 'ADMIN') DEFAULT 'USER', status ENUM('ACTIVE', 'BLOCKED') DEFAULT 'ACTIVE', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)"
                , "CREATE TABLE profiles (profile_id INT PRIMARY KEY AUTO_INCREMENT, user_id INT NOT NULL UNIQUE, full_name VARCHAR(100) NOT NULL, gender ENUM('Male', 'Female', 'Other'), dob DATE, religion VARCHAR(50), caste VARCHAR(50), mother_tongue VARCHAR(50), education VARCHAR(100), occupation VARCHAR(100), city VARCHAR(50), state VARCHAR(50), country VARCHAR(50) DEFAULT 'India', profile_created_by ENUM('Self', 'Parent', 'Sibling', 'Friend'), about_me TEXT, profile_photo VARCHAR(255), phone_number VARCHAR(15), FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE)"
                , "CREATE TABLE interests (interest_id INT PRIMARY KEY AUTO_INCREMENT, sender_id INT NOT NULL, receiver_id INT NOT NULL, status ENUM('PENDING', 'ACCEPTED', 'REJECTED') DEFAULT 'PENDING', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY (sender_id) REFERENCES users(user_id) ON DELETE CASCADE, FOREIGN KEY (receiver_id) REFERENCES users(user_id) ON DELETE CASCADE)"
                , "CREATE TABLE photos (photo_id INT PRIMARY KEY AUTO_INCREMENT, user_id INT NOT NULL, photo_path VARCHAR(255) NOT NULL, is_profile_photo BOOLEAN DEFAULT FALSE, status ENUM('APPROVED', 'REJECTED') DEFAULT 'APPROVED', FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE)"
                , "INSERT INTO users (email, password, role, status) VALUES ('admin@soulnest.com', 'admin123', 'ADMIN', 'ACTIVE')"
                }; try { Class.forName("com.mysql.cj.jdbc.Driver"); out.println("<div>Connecting to database server...
        </div>");

        try (Connection conn = DriverManager.getConnection(url, user, pass);
        Statement stmt = conn.createStatement()) {

        for (String sql : sqlCommands) {
        out.println("<div>Executing: " + sql + "...</div>");
        stmt.execute(sql);
        out.println("<div class='success'> -> Done.</div>");
        }
        out.println("<h3 class='success'>Database Reset Successfully!</h3>");
        }
        } catch (Exception e) {
        out.println("<h3 class='error'>Error: " + e.getMessage() + "</h3>");
        e.printStackTrace(new java.io.PrintWriter(out));
        }
        %>
        </div>
        <br>
        <a href="login.jsp"
            style="display:inline-block; padding: 10px 20px; background: #e53e3e; color: white; text-decoration: none; border-radius: 5px;">Go
            to Login</a>
    </body>

    </html>