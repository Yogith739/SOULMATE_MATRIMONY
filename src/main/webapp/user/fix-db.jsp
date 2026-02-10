<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.soulnest.util.DBConnection" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Fixing Database</title>
        </head>

        <body>
            <% String[] sqls={ "ALTER TABLE profiles ADD COLUMN IF NOT EXISTS rashi VARCHAR(100)"
                , "ALTER TABLE profiles ADD COLUMN IF NOT EXISTS nakshathra VARCHAR(100)"
                , "ALTER TABLE profiles ADD COLUMN IF NOT EXISTS hobbies VARCHAR(255)"
                , "ALTER TABLE profiles ADD COLUMN IF NOT EXISTS blood_group VARCHAR(20)"
                , "ALTER TABLE profiles ADD COLUMN IF NOT EXISTS lifestyle VARCHAR(255)"
                , "ALTER TABLE profiles ADD COLUMN IF NOT EXISTS family_details TEXT" }; try (Connection
                conn=DBConnection.getConnection(); Statement stmt=conn.createStatement()) { out.println("<h2>Running
                Database Updates...</h2>");
                for (String sql : sqls) {
                try {
                stmt.execute(sql);
                out.println("<p style='color:green;'>✅ Success: " + sql + "</p>");
                } catch (SQLException e) {
                // If column exists, some drivers throw error even with IF NOT EXISTS
                if (e.getMessage().contains("Duplicate column")) {
                out.println("<p style='color:blue;'>ℹ️ Already Exists: " + sql + "</p>");
                } else {
                out.println("<p style='color:red;'>❌ Error: " + sql + " - " + e.getMessage() + "</p>");
                }
                }
                }
                out.println("
                <hr>
                <p><b>Done! You can now <a href='dashboard.jsp'>Go to Dashboard</a></b></p>");
                } catch (Exception e) {
                out.println("<h1 style='color:red;'>System Error: " + e.getMessage() + "</h1>");
                }
                %>
        </body>

        </html>