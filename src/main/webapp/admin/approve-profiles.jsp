<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Pending Approvals - SoulNest Admin</title>
                <link rel="stylesheet" href="../css/style.css">
                <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
                    rel="stylesheet">
            </head>

            <body>
                <nav>
                    <div class="logo">SoulNest (Admin)</div>
                    <div class="auth-buttons">
                        <span style="margin-right: 15px;">Admin Control Panel</span>
                        <a href="../logout" class="btn btn-secondary">Logout</a>
                    </div>
                </nav>
                <div class="dashboard-grid">
                    <div class="sidebar">
                        <ul>
                            <li><a href="../index.jsp">🏠 Website Home</a></li>
                            <li><a href="dashboard.jsp">Stats Overview</a></li>
                            <li><a href="approve-profiles.jsp" class="active">Pending Approvals</a></li>
                            <li><a href="photo-approval.jsp">Photo Moderation</a></li>
                            <li><a href="users.jsp">Manage Users</a></li>
                            <li><a href="reports.jsp">Reports</a></li>
                        </ul>
                    </div>
                    <div class="main-content">
                        <h2>Pending Approvals</h2>
                        <p style="color: #666; margin-bottom: 2rem;">Review new profiles before they go live.</p>

                        <div style="text-align: center; padding: 4rem; background: white; border-radius: 10px;">
                            <div style="font-size: 4rem; margin-bottom: 1rem;">✅</div>
                            <h3>All caught up!</h3>
                            <p style="color: #888;">There are no new profile approvals pending at this time.</p>
                        </div>
                    </div>
                </div>
            </body>

            </html>