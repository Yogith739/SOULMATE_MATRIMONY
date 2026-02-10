<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page
        import="com.soulnest.model.User, com.soulnest.model.Profile, com.soulnest.dao.ProfileDAO, java.sql.*, com.soulnest.util.DBConnection"
        %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>System Diagnostics</title>
        </head>

        <body style="font-family: sans-serif; padding: 20px; background: #f4f7f6;">
            <h1>SoulNest System Diagnostics</h1>

            <div
                style="background: white; padding: 20px; border-radius: 12px; margin-bottom: 20px; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
                <h3>1. Session Information</h3>
                <% User sessionUser=(User) session.getAttribute("user"); if (sessionUser==null) { %>
                    <p style='color: #e53e3e;'>❌ No user in session! Please log in first.</p>
                    <% } else { %>
                        <p>✅ Logged in as: <b>
                                <%= sessionUser.getEmail() %>
                            </b></p>
                        <p>✅ User ID in Session: <b>
                                <%= sessionUser.getUserId() %>
                            </b></p>
                        <% } %>
            </div>

            <div
                style="background: white; padding: 20px; border-radius: 12px; margin-bottom: 20px; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
                <h3>2. Profile Database Check (Java View)</h3>
                <% if (sessionUser !=null) { ProfileDAO dao=new ProfileDAO(); try { Profile
                    p=dao.getProfileByUserId(sessionUser.getUserId()); if (p==null) { %>
                    <p style='color: #e53e3e;'>❌ ProfileDAO returned NULL for ID <%= sessionUser.getUserId() %>
                    </p>
                    <h4>Deep Debug:</h4>
                    <% try (Connection conn=DBConnection.getConnection(); PreparedStatement
                        pstmt=conn.prepareStatement("SELECT * FROM profiles WHERE user_id=?")) { pstmt.setInt(1,
                        sessionUser.getUserId()); ResultSet rs=pstmt.executeQuery(); if (rs.next()) { %>
                        <p style='color: orange;'>⚠️ Data EXISTS in database, but ProfileDAO is failing to read it!</p>
                        <p>Found Name in DB: <%= rs.getString("full_name") %>
                        </p>
                        <% } else { %>
                            <p style='color: red;'>❌ DATA DOES NOT EXIST in this database for ID <%=
                                    sessionUser.getUserId() %>!</p>
                            <p>Listing all profiles in DB:</p>
                            <ul>
                                <% Statement st=conn.createStatement(); ResultSet rsAll=st.executeQuery("SELECT user_id,
                                    full_name FROM profiles"); while(rsAll.next()) { %>
                                    <li>User ID: <%= rsAll.getInt(1) %> | Name: <%= rsAll.getString(2) %>
                                    </li>
                                    <% } %>
                            </ul>
                            <% } } } else { %>
                                <p style='color: #38b2ac;'>✅ Java sees your profile perfectly!</p>
                                <p>Name: <%= p.getFullName() %>
                                </p>
                                <% } } catch (Exception e) { %>
                                    <p style='color:red;'>Error in DAO: <%= e.toString() %>
                                    </p>
                                    <% e.printStackTrace(new java.io.PrintWriter(out)); } } %>
            </div>

            <div style="background: white; padding: 20px; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
                <h3>3. Database Connectivity</h3>
                <% try (Connection conn=DBConnection.getConnection()) { %>
                    <p style='color: #38b2ac;'>✅ Connected to: <b>
                            <%= conn.getMetaData().getURL() %>
                        </b></p>
                    <p>User: <%= conn.getMetaData().getUserName() %>
                    </p>
                    <% } catch (Exception e) { %>
                        <p style='color: #e53e3e;'>❌ Connection failed: <%= e.getMessage() %>
                        </p>
                        <% } %>
            </div>

            <p style="margin-top: 30px;"><a href="user/dashboard.jsp"
                    style="text-decoration: none; color: #4299e1; font-weight: bold;">← Return to Dashboard</a></p>
        </body>

        </html>