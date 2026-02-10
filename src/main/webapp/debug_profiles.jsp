<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.soulnest.util.DBConnection" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Debug Profiles</title>
            <style>
                table {
                    border-collapse: collapse;
                    width: 100%;
                }

                th,
                td {
                    border: 1px solid #ccc;
                    padding: 8px;
                    text-align: left;
                }

                th {
                    background: #eee;
                }
            </style>
        </head>

        <body>
            <h2>Profile Data Debug</h2>
            <table>
                <tr>
                    <th>User ID</th>
                    <th>Full Name</th>
                    <th>Gender</th>
                    <th>Profile Photo (Raw)</th>
                    <th>Expected Card Pic URL</th>
                </tr>
                <% String contextPath=request.getContextPath(); try (Connection conn=DBConnection.getConnection();
                    Statement stmt=conn.createStatement(); ResultSet rs=stmt.executeQuery("SELECT user_id, full_name,
                    gender, profile_photo FROM profiles")) { while(rs.next()) { String pp=rs.getString("profile_photo");
                    String gender=rs.getString("gender"); String cardPic=(pp !=null && !pp.isEmpty()) ? contextPath
                    + "/" + pp : contextPath + ("/Male".equalsIgnoreCase(gender) ? "/images/groom1.jpg"
                    : "/images/bride1.jpg" ); %>
                    <tr>
                        <td>
                            <%= rs.getInt("user_id") %>
                        </td>
                        <td>
                            <%= rs.getString("full_name") %>
                        </td>
                        <td>
                            <%= gender %>
                        </td>
                        <td>
                            <%= pp %>
                        </td>
                        <td>
                            <%= cardPic %>
                        </td>
                    </tr>
                    <% } } catch(Exception e) { out.print("<tr>
                        <td colspan='5' style='color:red;'>Error: " + e.getMessage() + "</td>
                        </tr>");
                        e.printStackTrace();
                        }
                        %>
            </table>
        </body>

        </html>