<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.*" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"USER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } PhotoDAO photoDAO=new PhotoDAO(); List<Photo>
            photos=photoDAO.getPhotosByUserId(user.getUserId()); String msg=request.getParameter("msg");

            MessageDAO mDAO = new MessageDAO();
            InterestDAO iDAO = new InterestDAO();
            int navTotal = mDAO.getUnreadCount(user.getUserId()) + iDAO.getReceivedInterests(user.getUserId()).size();
            %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>My Photos - SoulNest</title>
                <link rel="stylesheet" href="../css/style.css">
                <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
                    rel="stylesheet">
                <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
                <style>
                    .dashboard-grid {
                        display: grid;
                        grid-template-columns: 320px 1fr;
                        gap: 30px;
                        max-width: 1400px;
                        margin: 0 auto;
                        padding: 40px 20px;
                        align-items: start;
                    }

                    .sidebar-premium {
                        background: rgba(255, 255, 255, 0.9);
                        border-radius: 30px;
                        padding: 30px;
                        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.05);
                        border: 1px solid rgba(255, 255, 255, 0.8);
                        backdrop-filter: blur(10px);
                        position: sticky;
                        top: 100px;
                    }

                    .sidebar-link {
                        text-decoration: none;
                        color: #4a5568;
                        padding: 12px 20px;
                        border-radius: 12px;
                        display: flex;
                        align-items: center;
                        justify-content: space-between;
                        font-weight: 500;
                        transition: 0.3s;
                        margin-bottom: 5px;
                    }

                    .sidebar-link:hover {
                        background: rgba(230, 57, 70, 0.05);
                        color: #e63946;
                    }

                    .sidebar-link.active {
                        background: #e63946;
                        color: white !important;
                        box-shadow: 0 8px 15px rgba(230, 57, 70, 0.2);
                    }

                    .photo-grid {
                        display: grid;
                        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
                        gap: 25px;
                    }

                    .photo-card {
                        background: white;
                        border-radius: 20px;
                        overflow: hidden;
                        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.05);
                        border: 1px solid #f0f0f0;
                        transition: 0.3s;
                    }

                    .photo-card:hover {
                        transform: scale(1.02);
                    }

                    .photo-display {
                        width: 100%;
                        height: 250px;
                        object-fit: cover;
                    }
                </style>
            </head>

            <body class="dashboard-body">
                <nav>
                    <div class="logo">soul<span>nest</span></div>
                    <ul style="display:flex; list-style:none; gap:20px;">
                        <li><a href="../index.jsp">Home</a></li>
                        <li><a href="dashboard.jsp">Dashboard</a></li>
                        <li><a href="search.jsp">Search</a></li>
                        <li><a href="interests.jsp">Inbox <% if(navTotal> 0) { %><span
                                        style="background:#e53e3e; color:white; padding:2px 8px; border-radius:10px; font-size:0.75rem;">
                                        <%= navTotal %>
                                    </span>
                                    <% } %></a></li>
                    </ul>
                    <div class="auth-buttons"><a href="../logout" class="btn btn-primary"
                            style="background:#e63946; border:none; border-radius:12px;">Logout</a></div>
                </nav>
                <div class="dashboard-grid">
                    <aside class="sidebar-premium">
                        <h3
                            style="color:#1a1a1a; font-size:1.1rem; margin-bottom:20px; letter-spacing:1px; font-weight:800; border-bottom:3px solid #e63946; padding-bottom:8px; display:inline-block;">
                            QUICK ACCESS</h3>
                        <div style="display:flex; flex-direction:column; gap:8px;">
                            <a href="dashboard.jsp" class="sidebar-link">🏠 Dashboard</a>
                            <a href="profile.jsp" class="sidebar-link">👤 Manage Profile</a>
                            <a href="photos.jsp" class="sidebar-link active">🖼️ Photo Gallery</a>
                            <a href="interests.jsp" class="sidebar-link"><span>📩 Inbox</span>
                                <% if(navTotal> 0) { %>
                                    <span
                                        style="background:#e63946; color:white; padding:1px 7px; border-radius:10px; font-size:0.75rem;">
                                        <%= navTotal %>
                                    </span>
                                    <% } %>
                            </a>
                            <a href="search.jsp" class="sidebar-link">🔍 Find Matches</a>
                            <a href="plans.jsp" class="sidebar-link">💎 Get Premium</a>
                        </div>
                    </aside>

                    <main class="main-content">
                        <header style="margin-bottom: 3.5rem;">
                            <h2
                                style="font-size: 4rem; font-weight: 400; color: #1a1a1a; margin: 0; font-family: 'Great Vibes', cursive; letter-spacing: 2px;">
                                Photo Gallery</h2>
                            <p style="color: #666; font-size: 1.1rem; margin-top: -5px;">High quality photos increase
                                your match rate by 5x!</p>
                        </header>
                        <% if (msg !=null) { %>
                            <div
                                style="background:#e6fffa; color:#2c7a7b; padding:1.2rem; border-radius:15px; margin-bottom:2rem; border-left:5px solid #38b2ac;">
                                ✅ <%= msg %>
                            </div>
                            <% } %>
                                <div
                                    style="background:white; padding:2.5rem; border-radius:30px; box-shadow:0 10px 30px rgba(0,0,0,0.02); border:1px solid #f0f0f0; margin-bottom:3rem;">
                                    <h3
                                        style="margin-top:0; font-size:1.2rem; font-weight:800; color:#1a1a1a; margin-bottom:1.5rem;">
                                        Upload New Photo</h3>
                                    <form action="../upload-photo" method="post" enctype="multipart/form-data"
                                        style="display:flex; gap:15px; align-items:center;"><input type="file"
                                            name="photo" required
                                            style="padding:10px; border:2px dashed #e2e8f0; border-radius:12px; flex-grow:1;"><button
                                            type="submit" class="btn btn-primary"
                                            style="background:#e63946; border:none; border-radius:12px; padding:12px 30px; font-weight:700;">Upload</button>
                                    </form>
                                </div>
                                <div class="photo-grid">
                                    <% if (photos !=null && !photos.isEmpty()) { for (Photo p : photos) { %>
                                        <div class="photo-card">
                                            <img src="<%= request.getContextPath() %>/<%= p.getPhotoPath() %>"
                                                class="photo-display">
                                            <div style="padding:15px; text-align:center;">
                                                <form action="../delete-photo" method="post" style="display:inline;">
                                                    <input type="hidden" name="photoId"
                                                        value="<%= p.getPhotoId() %>"><button type="submit"
                                                        style="background:none; border:none; color:#e53e3e; font-weight:600; cursor:pointer;"
                                                        onclick="return confirm('Delete this photo?')">🗑️
                                                        Delete</button>
                                                </form>
                                            </div>
                                        </div>
                                        <% } } else { %>
                                            <div
                                                style="grid-column:1/-1; text-align:center; padding:5rem; background:#fffaf0; border-radius:30px; border:2px dashed #fbd38d;">
                                                <span style="font-size:3rem;">📸</span>
                                                <h3 style="color:#7b341e; margin-top:20px;">No photos uploaded yet.</h3>
                                                <p style="color:#9c4221;">Add photos to make your profile stand out!</p>
                                            </div>
                                            <% } %>
                                </div>
                    </main>
                </div>
            </body>

            </html>