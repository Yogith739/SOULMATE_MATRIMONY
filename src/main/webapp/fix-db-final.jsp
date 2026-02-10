<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.soulnest.util.DBConnection" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Database Fix - SoulNest</title>
            <style>
                body {
                    font-family: sans-serif;
                    padding: 50px;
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
            </style>
        </head>

        <body>
            <h2>Repairing Database Schema...</h2>
            <% try (Connection conn=DBConnection.getConnection(); Statement stmt=conn.createStatement()) {
                out.println("<p>Checking for missing columns in 'profiles' table...</p>");

                // Add lifestyle column if missing
                try {
                stmt.executeUpdate("ALTER TABLE profiles ADD COLUMN lifestyle TEXT AFTER is_verified");
                out.println("<p class='success'>✓ Added 'lifestyle' column.</p>");
                } catch (SQLException e) {
                if (e.getMessage().contains("Duplicate column")) {
                out.println("<p>• 'lifestyle' column already exists.</p>");
                } else {
                out.println("<p class='error'>Error adding 'lifestyle': " + e.getMessage() + "</p>");
                }
                }

                // Add family_details column if missing
                try {
                stmt.executeUpdate("ALTER TABLE profiles ADD COLUMN family_details TEXT AFTER lifestyle");
                out.println("<p class='success'>✓ Added 'family_details' column.</p>");
                } catch (SQLException e) {
                if (e.getMessage().contains("Duplicate column")) {
                out.println("<p>• 'family_details' column already exists.</p>");
                } else {
                out.println("<p class='error'>Error adding 'family_details': " + e.getMessage() + "</p>");
                }
                }

                out.println("<h3 class='success'>Database Repair Complete!</h3>");
                out.println("<p>You can now try to register again.</p>");
                out.println("<a href='../register.jsp'>Go to Registration</a>");

                } catch (Exception e) {
                out.println("<p class='error'>Critical Error: " + e.getMessage() + "</p>");
                e.printStackTrace();
                }
                %>
        </body>

        </html>