<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.soulnest.util.DBConnection" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Debug Messages</title>
            <style>
                table {
                    border-collapse: collapse;
                    width: 100%;
                    font-family: sans-serif;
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

                .sent {
                    color: blue;
                }

                .received {
                    color: green;
                }
            </style>
        </head>

        <body>
            <h2>Message Log (Last 20)</h2>
            <table>
                <tr>
                    <th>ID</th>
                    <th>Sender</th>
                    <th>Receiver</th>
                    <th>Text</th>
                    <th>Time</th>
                </tr>
                <% try (Connection conn=DBConnection.getConnection(); Statement stmt=conn.createStatement(); ResultSet
                    rs=stmt.executeQuery("SELECT m.*, s.email as sender_email, r.email as receiver_email FROM messages m
                    JOIN users s ON m.sender_id=s.user_id JOIN users r ON m.receiver_id=r.user_id ORDER BY m.sent_at
                    DESC LIMIT 20")) { while(rs.next()) { %>
                    <tr>
                        <td>
                            <%= rs.getInt("message_id") %>
                        </td>
                        <td>
                            <%= rs.getString("sender_email") %> (<%= rs.getInt("sender_id") %>)
                        </td>
                        <td>
                            <%= rs.getString("receiver_email") %> (<%= rs.getInt("receiver_id") %>)
                        </td>
                        <td>
                            <%= rs.getString("message_text") %>
                        </td>
                        <td>
                            <%= rs.getTimestamp("sent_at") %>
                        </td>
                    </tr>
                    <% } } catch(Exception e) { out.print("Error: " + e.getMessage());
            }
        %>
    </table>
</body>
</html>