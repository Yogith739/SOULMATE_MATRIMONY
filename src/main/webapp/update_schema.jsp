<%@ page import="java.sql.*" %>
    <%@ page import="com.soulnest.util.DBConnection" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Schema Update</title>
        </head>

        <body>
            <h2>Database Schema Update</h2>
            <% String message="" ; try (Connection conn=DBConnection.getConnection(); Statement
                stmt=conn.createStatement()) { try { stmt.executeUpdate("ALTER TABLE profiles ADD COLUMN phone_number
                VARCHAR(15)"); message="SUCCESS: Column 'phone_number' added to 'profiles' table." ; } catch
                (SQLException e) { if (e.getMessage().toLowerCase().contains("duplicate column")) {
                message="INFO: Column 'phone_number' already exists." ; } else { message="ERROR executing ALTER TABLE: "
                + e.getMessage(); e.printStackTrace(); } } } catch (Exception e) { message="FATAL ERROR: " +
                e.getMessage(); e.printStackTrace(); } %>
                <p style="font-size: 1.2rem; font-weight: bold; color: <%= message.startsWith(" SUCCESS") ? "green" :
                    (message.startsWith("INFO") ? "blue" : "red" ) %>">
                    <%= message %>
                </p>
                <br>
                <a href="user/profile.jsp">Return to Profile</a>
        </body>

        </html>