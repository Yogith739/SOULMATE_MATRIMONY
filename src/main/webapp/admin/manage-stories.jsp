<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.*" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } SuccessStoryDAO ssDAO=new SuccessStoryDAO();
            List<SuccessStory> pendingStories = ssDAO.getAllStories("PENDING");
            List<SuccessStory> approvedStories = ssDAO.getAllStories("APPROVED");
                %>
                <!DOCTYPE html>
                <html>

                <head>
                    <title>Manage Success Stories - SoulNest Admin</title>
                    <link rel="stylesheet" href="../css/style.css?v=3.0">
                    <link
                        href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Great+Vibes&display=swap"
                        rel="stylesheet">
                    <style>
                        .story-card {
                            background: white;
                            border-radius: 20px;
                            padding: 20px;
                            margin-bottom: 20px;
                            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.03);
                            border: 1px solid #ffe4e6;
                            display: flex;
                            gap: 20px;
                        }

                        .story-img {
                            width: 150px;
                            height: 150px;
                            border-radius: 15px;
                            object-fit: cover;
                            background: #f0f0f0;
                        }

                        .story-info {
                            flex: 1;
                        }

                        .status-badge {
                            padding: 5px 12px;
                            border-radius: 20px;
                            font-size: 0.75rem;
                            font-weight: 700;
                            text-transform: uppercase;
                        }

                        .status-pending {
                            background: #fff5f5;
                            color: #e53e3e;
                        }

                        .status-approved {
                            background: #f0fff4;
                            color: #38a169;
                        }
                    </style>
                </head>

                <body class="dashboard-body">
                    <nav>
                        <div class="logo">soul<span>nest</span> Admin</div>
                        <div class="auth-buttons">
                            <a href="../logout" class="btn btn-primary"
                                style="background:#e53e3e; border:none;">Logout</a>
                        </div>
                    </nav>

                    <div class="dashboard-grid">
                        <aside class="sidebar">
                            <div
                                style="font-family: 'Great Vibes', cursive; font-size: 2rem; color: #e63946; margin-bottom: 0.5rem; padding: 0 1.5rem;">
                                Admin Menu</div>
                            <ul>
                                <li><a href="../index.jsp">🏠 Website Home</a></li>
                                <li><a href="dashboard.jsp">Stats Overview</a></li>
                                <li><a href="approve-profiles.jsp">Pending Approvals</a></li>
                                <li><a href="photo-approval.jsp">Photo Moderation</a></li>
                                <li><a href="manage-stories.jsp" class="active">✨ Success Stories</a></li>
                                <li><a href="users.jsp">Manage Users</a></li>
                                <li><a href="reports.jsp">Reports</a></li>
                            </ul>
                        </aside>

                        <main class="main-content">
                            <header style="margin-bottom: 3rem;">
                                <h2 style="font-size: 2.5rem; font-weight: 800; color: #1a1a1a;">SUCCESS STORIES</h2>
                                <p style="color: #666;">Approve or manage stories shared by our happy couples.</p>
                            </header>

                            <% if (request.getParameter("msg") !=null) { %>
                                <div
                                    style="background: #f0fff4; color: #38a169; padding: 15px; border-radius: 12px; margin-bottom: 25px; font-weight: 600;">
                                    <%= request.getParameter("msg") %>
                                </div>
                                <% } %>

                                    <h3 style="margin-bottom: 1.5rem;">Pending Approval (<%= pendingStories.size() %>)
                                    </h3>
                                    <% if (pendingStories.isEmpty()) { %>
                                        <p
                                            style="color: #888; background: white; padding: 2rem; border-radius: 20px; text-align: center; border: 1px dashed #ffe4e6;">
                                            No pending stories to review.</p>
                                        <% } else { %>
                                            <% for (SuccessStory s : pendingStories) { %>
                                                <div class="story-card">
                                                    <% String pPath=(s.getPhotoPath() !=null) ? s.getPhotoPath()
                                                        : "images/success1.png" ; %>
                                                        <img src="../<%= pPath %>" class="story-img"
                                                            onerror="this.src='../images/success1.png'">
                                                        <div class="story-info">
                                                            <div
                                                                style="display: flex; justify-content: space-between; align-items: start;">
                                                                <h4 style="margin: 0; font-size: 1.2rem;">
                                                                    <%= s.getPartnerName() %>
                                                                </h4>
                                                                <span class="status-badge status-pending">Pending</span>
                                                            </div>
                                                            <p
                                                                style="color: #666; margin: 10px 0; font-size: 0.95rem; line-height: 1.5;">
                                                                <%= s.getStoryText() %>
                                                            </p>
                                                            <div style="display: flex; gap: 10px; margin-top: 15px;">
                                                                <a href="approve-story-action.jsp?id=<%= s.getStoryId() %>&action=approve"
                                                                    class="btn btn-primary"
                                                                    style="background: #38a169; border: none; padding: 8px 20px; font-size: 0.9rem;">Approve</a>
                                                                <a href="approve-story-action.jsp?id=<%= s.getStoryId() %>&action=reject"
                                                                    class="btn btn-secondary"
                                                                    style="padding: 8px 20px; font-size: 0.9rem;">Reject</a>
                                                            </div>
                                                        </div>
                                                </div>
                                                <% } %>
                                                    <% } %>

                                                        <h3 style="margin-top: 3rem; margin-bottom: 1.5rem;">Approved
                                                            Stories</h3>
                                                        <% for (SuccessStory s : approvedStories) { %>
                                                            <div class="story-card">
                                                                <% String aPath=(s.getPhotoPath() !=null) ?
                                                                    s.getPhotoPath() : "images/success1.png" ; %>
                                                                    <img src="../<%= aPath %>" class="story-img"
                                                                        onerror="this.src='../images/success1.png'">
                                                                    <div class="story-info">
                                                                        <div
                                                                            style="display: flex; justify-content: space-between; align-items: start;">
                                                                            <h4 style="margin: 0; font-size: 1.2rem;">
                                                                                <%= s.getPartnerName() %>
                                                                            </h4>
                                                                            <span
                                                                                class="status-badge status-approved">Approved</span>
                                                                        </div>
                                                                        <p
                                                                            style="color: #666; margin: 10px 0; font-size: 0.95rem; line-height: 1.5;">
                                                                            <%= s.getStoryText() %>
                                                                        </p>
                                                                        <a href="approve-story-action.jsp?id=<%= s.getStoryId() %>&action=delete"
                                                                            style="color: #e53e3e; text-decoration: none; font-size: 0.85rem; font-weight: 600;">Delete
                                                                            Story</a>
                                                                    </div>
                                                            </div>
                                                            <% } %>
                        </main>
                    </div>
                </body>

                </html>