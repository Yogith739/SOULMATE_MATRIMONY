<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.soulnest.util.DBConnection" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Database Test - SoulNest</title>
            <style>
                body {
                    font-family: Arial, sans-serif;
                    max-width: 1200px;
                    margin: 50px auto;
                    padding: 20px;
                    background: #f5f5f5;
                }

                .test-section {
                    background: white;
                    padding: 20px;
                    margin-bottom: 20px;
                    border-radius: 8px;
                    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
                }

                .success {
                    color: #38a169;
                    background: #e6fffa;
                    padding: 10px;
                    border-left: 4px solid #38a169;
                    margin: 10px 0;
                }

                .error {
                    color: #e53e3e;
                    background: #fee;
                    padding: 10px;
                    border-left: 4px solid #e53e3e;
                    margin: 10px 0;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                    margin-top: 10px;
                    font-size: 14px;
                }

                th,
                td {
                    padding: 8px;
                    text-align: left;
                    border-bottom: 1px solid #ddd;
                }

                th {
                    background: #e53e3e;
                    color: white;
                }
            </style>
        </head>

        <body>
            <h1>🔍 SoulNest Database Diagnostic Tool</h1>

            <div class="test-section">
                <h2>1. Database Connection & System Info</h2>
                <% try { Connection conn=DBConnection.getConnection(); if (conn !=null && !conn.isClosed()) { %>
                    <div class="success">✅ Database connection successful!</div>
                    <p><strong>Database:</strong>
                        <%= conn.getCatalog() %>
                    </p>
                    <p><strong>User:</strong>
                        <%= conn.getMetaData().getUserName() %>
                    </p>
                    <% conn.close(); } } catch (Exception e) { %>
                        <div class="error">❌ Connection failed: <%= e.getMessage() %>
                        </div>
                        <% } %>
            </div>

            <div class="test-section">
                <h2>2. Table Presence Check</h2>
                <table>
                    <tr>
                        <th>Table Name</th>
                        <th>Status</th>
                        <th>Record Count</th>
                    </tr>
                    <% String[] tables={"users", "profiles" , "subscriptions" , "interests" }; try (Connection
                        conn=DBConnection.getConnection()) { for(String tableName : tables) { try (Statement
                        stmt=conn.createStatement(); ResultSet rs=stmt.executeQuery("SELECT COUNT(*) FROM " + tableName)) {
                            rs.next();
                            int count = rs.getInt(1);
            %>
                            <tr><td><%= tableName %></td><td class=" success">✅ Exists</td>
                        <td>
                            <%= count %>
                        </td>
                        </tr>
                        <% } catch (Exception e) { %>
                            <tr>
                                <td>
                                    <%= tableName %>
                                </td>
                                <td class="error">❌ Missing/Error</td>
                                <td>N/A</td>
                            </tr>
                            <% } } } catch (Exception e) {} %>
                </table>
            </div>

            <div class="test-section">
                <h2>3. Gender Distribution (Profiles)</h2>
                <% try (Connection conn=DBConnection.getConnection(); Statement stmt=conn.createStatement(); ResultSet
                    rs=stmt.executeQuery("SELECT gender, COUNT(*) FROM profiles GROUP BY gender")) { %>
                    <table>
                        <tr>
                            <th>Gender</th>
                            <th>Count</th>
                        </tr>
                        <% while (rs.next()) { %>
                            <tr>
                                <td>
                                    <%= rs.getString(1) %>
                                </td>
                                <td>
                                    <%= rs.getInt(2) %>
                                </td>
                            </tr>
                            <% } %>
                    </table>
                    <% } catch (Exception e) { %>
                        <div class="error">❌ Error: <%= e.getMessage() %>
                        </div>
                        <% } %>
            </div>

            <div class="test-section" style="background: #e6fffa;">
                <h2>🛠️ Current User Debug</h2>
                <% com.soulnest.model.User currentUser=(com.soulnest.model.User) session.getAttribute("user"); if
                    (currentUser !=null) { %>
                    <p><strong>Logged in User ID:</strong>
                        <%= currentUser.getUserId() %>
                    </p>
                    <p><strong>Email:</strong>
                        <%= currentUser.getEmail() %>
                    </p>
                    <% try (Connection conn=DBConnection.getConnection(); PreparedStatement
                        pstmt=conn.prepareStatement("SELECT * FROM profiles WHERE user_id=?")) { pstmt.setInt(1,
                        currentUser.getUserId()); ResultSet rs=pstmt.executeQuery(); if (rs.next()) { String
                        g=rs.getString("gender"); String opp="Female" .equalsIgnoreCase(g) ? "Male" : "Female" ; %>
                        <div class="success">
                            ✅ Profile Found!<br>
                            Gender: <strong>
                                <%= g %>
                            </strong><br>
                            Looking for: <strong>
                                <%= opp %>
                            </strong>
                        </div>
                        <% } else { %>
                            <div class="error">❌ No Profile record found for this User ID in 'profiles' table!</div>
                            <% } } catch (Exception e) { out.println(e.getMessage()); } %>
                                <% } else { %>
                                    <div class="error">❌ No user in session. Please login first.</div>
                                    <% } %>
            </div>

            <div style="text-align: center; margin-top: 30px;">
                <a href="dashboard.jsp"
                    style="background: #e53e3e; color: white; padding: 12px 24px; text-decoration: none; border-radius: 8px; display: inline-block;">
                    ← Back to Dashboard
                </a>
            </div>
        </body>

        </html>
