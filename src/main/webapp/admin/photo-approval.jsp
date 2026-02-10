<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.User, com.soulnest.dao.PhotoDAO, java.util.List, java.util.Map" %>
        <% User admin=(User) session.getAttribute("user"); if (admin==null || !"ADMIN".equals(admin.getRole())) {
            response.sendRedirect("../login.jsp"); return; } PhotoDAO photoDAO=new PhotoDAO(); List<Map<String, Object>>
            pending = photoDAO.getPendingPhotos();
            %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Photo Approval - Admin Portal</title>
                <link rel="stylesheet" href="../css/style.css">
                <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
                    rel="stylesheet">
                <style>
                    .approval-card {
                        background: white;
                        border-radius: 20px;
                        overflow: hidden;
                        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
                        display: flex;
                        flex-direction: column;
                    }

                    .approval-img {
                        width: 100%;
                        height: 250px;
                        background-size: cover;
                        background-position: center;
                    }

                    .approval-info {
                        padding: 1.5rem;
                        text-align: center;
                    }

                    .btn-group {
                        display: grid;
                        grid-template-columns: 1fr 1fr;
                        gap: 10px;
                        margin-top: 1rem;
                    }
                </style>
            </head>

            <body class="dashboard-body">
                <nav>
                    <div class="logo">soul<span>nest</span> Admin</div>
                    <div class="auth-buttons">
                        <a href="../logout" class="btn btn-primary" style="background:#e53e3e; border:none;">Logout</a>
                    </div>
                </nav>
                <div class="dashboard-grid">
                    <aside class="sidebar">
                        <ul>
                            <li><a href="../index.jsp">🏠 Website Home</a></li>
                            <li><a href="dashboard.jsp">Stats Overview</a></li>
                            <li><a href="approve-profiles.jsp">Pending Approvals</a></li>
                            <li><a href="photo-approval.jsp" class="active">Photo Moderation</a></li>
                            <li><a href="users.jsp">Manage Users</a></li>
                            <li><a href="reports.jsp">Reports</a></li>
                        </ul>
                    </aside>
                    <main class="main-content">
                        <header style="margin-bottom: 2.5rem;">
                            <h2 style="font-size: 2.5rem; font-weight: 800; color: #1a1a1a;">Pending Photos</h2>
                            <p style="color: #888;">Review and approve user profile pictures.</p>
                        </header>
                        <div class="profile-grid">
                            <% if(pending==null || pending.isEmpty()) { %>
                                <div
                                    style="grid-column: span 3; text-align: center; padding: 4rem; background: #fafafa; border-radius: 30px; border: 1px dashed #ddd;">
                                    <span style="font-size: 3rem;">✅</span>
                                    <h3 style="color: #666; margin-top: 1rem;">All caught up!</h3>
                                    <p style="color: #999;">No pending photos to review at this moment.</p>
                                </div>
                                <% } else { for(Map<String, Object> p : pending) {
                                    %>
                                    <div class="approval-card">
                                        <div class="approval-img"
                                            style="background-image: url('<%= request.getContextPath() %>/<%= p.get("
                                            photo_path") %>');"></div>
                                        <div class="approval-info">
                                            <h4 style="font-weight: 700; color: #333; margin-bottom: 0.5rem;">
                                                <%= p.get("full_name") %>
                                            </h4>
                                            <div class="btn-group">
                                                <a href="UpdatePhoto?id=<%= p.get(" photo_id") %>&status=APPROVED"
                                                    class="btn btn-primary" style="background: #48bb78; border: none;
                                                    font-size: 0.85rem;">Approve</a>
                                                <a href="UpdatePhoto?id=<%= p.get(" photo_id") %>&status=REJECTED"
                                                    class="btn btn-primary" style="background: #e53e3e; border: none;
                                                    font-size: 0.85rem;">Reject</a>
                                            </div>
                                        </div>
                                    </div>
                                    <% } } %>
                        </div>
                    </main>
                </div>
            </body>

            </html>