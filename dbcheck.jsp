<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.soulnest.util.DBConnection" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>DB Check</title>
        </head>

        <body>
            <h2>Users Table</h2>
            <table border="1">
                <tr>
                    <th>ID</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Status</th>
                </tr>
                <% try (Connection conn=DBConnection.getConnection(); Statement stmt=conn.createStatement(); ResultSet
                    rs=stmt.executeQuery("SELECT * FROM users")) { while(rs.next()) { %>
                    <tr>
                        <td>
                            <%= rs.getInt("user_id") %>
                        </td>
                        <td>
                            <%= rs.getString("email") %>
                        </td>
                        <td>
                            <%= rs.getString("role") %>
                        </td>
                        <td>
                            <%= rs.getString("status") %>
                        </td>
                    </tr>
                    <% } } catch(Exception e) { e.printStackTrace(); } %>
            </table>

            <h2>Profiles Table</h2>
            <table border="1">
                <tr>
                    <th>User ID</th>
                    <th>Name</th>
                    <th>Gender</th>
                    <th>City</th>
                    <th>Photo</th>
                </tr>
                <% try (Connection conn=DBConnection.getConnection(); Statement stmt=conn.createStatement(); ResultSet
                    rs=stmt.executeQuery("SELECT * FROM profiles")) { while(rs.next()) { %>
                    <tr>
                        <td>
                            <%= rs.getInt("user_id") %>
                        </td>
                        <td>
                            <%= rs.getString("full_name") %>
                        </td>
                        <td>
                            <%= rs.getString("gender") %>
                        </td>
                        <td>
                            <%= rs.getString("city") %>
                        </td>
                        <td>
                            <%= rs.getString("profile_photo") %>
                        </td>
                    </tr>
                    <% } } catch(Exception e) { e.printStackTrace(); } %>
            </table>
        </body>

        </html>