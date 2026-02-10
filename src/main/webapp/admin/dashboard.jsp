<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page
        import="com.soulnest.model.User, com.soulnest.model.Profile, com.soulnest.dao.UserDAO, com.soulnest.dao.ProfileDAO, com.soulnest.dao.SubscriptionDAO, com.soulnest.dao.SuccessStoryDAO, java.util.List"
        %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } UserDAO userDAO=new UserDAO(); ProfileDAO profileDAO=new
            ProfileDAO(); SubscriptionDAO subDAO=new SubscriptionDAO(); SuccessStoryDAO ssDAO=new SuccessStoryDAO(); int
            totalUsers=userDAO.getTotalUsersCount(); int activeProfiles=profileDAO.getActiveProfilesCount(); double
            totalRevenue=subDAO.getTotalRevenue(); int pendingStories=ssDAO.getPendingStoriesCount(); List<Profile>
            recentProfiles = profileDAO.getAllProfiles();

            if (recentProfiles.size() > 5) {
            recentProfiles = recentProfiles.subList(0, 5);
            }
            %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Admin Dashboard - SoulNest Matrimony</title>
                <link rel="stylesheet" href="../css/style.css?v=3.0">
                <link
                    href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Great+Vibes&family=Montserrat:wght@400;700;800&display=swap"
                    rel="stylesheet">
            </head>

            <body class="dashboard-body">
                <div class="heart-rain" id="heartRain"></div>

                <nav>
                    <div class="logo">soul<span>nest</span> Admin</div>
                    <div class="auth-buttons">
                        <a href="../logout" class="btn btn-primary" style="background:#e53e3e; border:none;">Logout</a>
                    </div>
                </nav>

                <div class="dashboard-grid">
                    <aside class="sidebar">
                        <div
                            style="font-family: var(--elegant-font); font-size: 2rem; color: var(--secondary); margin-bottom: 0.5rem; padding: 0 1.5rem;">
                            Admin Menu</div>
                        <ul>
                            <li><a href="../index.jsp">🏠 Website Home</a></li>
                            <li><a href="dashboard.jsp" class="active">Stats Overview</a></li>
                            <li><a href="approve-profiles.jsp">Pending Approvals</a></li>
                            <li><a href="photo-approval.jsp">Photo Moderation</a></li>
                            <li><a href="manage-stories.jsp">✨ Success Stories</a></li>
                            <li><a href="users.jsp">Manage Users</a></li>
                            <li><a href="reports.jsp">Reports</a></li>
                        </ul>
                    </aside>

                    <main class="main-content">
                        <header style="margin-bottom: 3rem;">
                            <p
                                style="font-family: var(--elegant-font); font-size: 2rem; color: var(--secondary); margin-bottom: -0.5rem;">
                                A Revolution in Love</p>
                            <h2 style="font-size: 3rem; font-weight: 800; color: #1a1a1a; text-transform: uppercase;">
                                System Overview</h2>
                        </header>

                        <div
                            style="display: grid; grid-template-columns: repeat(4, 1fr); gap: 1.5rem; margin-bottom: 3rem;">
                            <!-- Revenue Card -->
                            <div
                                style="background: white; padding: 1.5rem; border-radius: 25px; border: 1px solid #ffe4e6; box-shadow: 0 10px 30px rgba(0,0,0,0.03); text-align: center;">
                                <div
                                    style="font-size: 0.75rem; color: #888; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 5px;">
                                    Revenue</div>
                                <div
                                    style="font-size: 1.8rem; font-weight: 800; color: var(--secondary); font-family: var(--modern-font);">
                                    ₹<%= String.format("%.0f", totalRevenue) %>
                                </div>
                            </div>
                            <!-- Users Card -->
                            <div
                                style="background: white; padding: 1.5rem; border-radius: 25px; border: 1px solid #ffe4e6; box-shadow: 0 10px 30px rgba(0,0,0,0.03); text-align: center;">
                                <div
                                    style="font-size: 0.75rem; color: #888; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 5px;">
                                    Total Users</div>
                                <div
                                    style="font-size: 1.8rem; font-weight: 800; color: #1a1a1a; font-family: var(--modern-font);">
                                    <%= totalUsers %>
                                </div>
                            </div>
                            <!-- Profiles Card -->
                            <div
                                style="background: white; padding: 1.5rem; border-radius: 25px; border: 1px solid #ffe4e6; box-shadow: 0 10px 30px rgba(0,0,0,0.03); text-align: center;">
                                <div
                                    style="font-size: 0.75rem; color: #888; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 5px;">
                                    Active Profiles</div>
                                <div
                                    style="font-size: 1.8rem; font-weight: 800; color: #1a1a1a; font-family: var(--modern-font);">
                                    <%= activeProfiles %>
                                </div>
                            </div>
                            <!-- Pending Stories Card -->
                            <div
                                style="background: white; padding: 1.5rem; border-radius: 25px; border: 1px solid #ffe4e6; box-shadow: 0 10px 30px rgba(0,0,0,0.03); text-align: center;">
                                <div
                                    style="font-size: 0.75rem; color: #888; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 5px;">
                                    Pending Stories</div>
                                <div
                                    style="font-size: 1.8rem; font-weight: 800; color: #e53e3e; font-family: var(--modern-font);">
                                    <%= pendingStories %>
                                </div>
                            </div>
                        </div>

                        <h3 style="margin-bottom: 1.5rem; font-family: var(--modern-font);">Recent Member Activity</h3>
                        <div
                            style="background: white; border-radius: 30px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.03); border: 1px solid #ffe4e6;">
                            <table style="width: 100%; border-collapse: collapse;">
                                <thead>
                                    <tr
                                        style="background: #fffafa; text-align: left; border-bottom: 1px solid #ffe4e6;">
                                        <th style="padding: 1.2rem; font-size: 0.8rem; color: #888;">NAME</th>
                                        <th style="padding: 1.2rem; font-size: 0.8rem; color: #888;">GENDER</th>
                                        <th style="padding: 1.2rem; font-size: 0.8rem; color: #888;">CITY</th>
                                        <th style="padding: 1.2rem; font-size: 0.8rem; color: #888;">STATUS</th>
                                        <th
                                            style="padding: 1.2rem; font-size: 0.8rem; color: #888; text-align: center;">
                                            ACTION</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Profile p : recentProfiles) { %>
                                        <tr style="border-bottom: 1px solid #f9f9f9;">
                                            <td style="padding: 1.2rem; font-weight: 600;">
                                                <%= p.getFullName() %>
                                            </td>
                                            <td style="padding: 1.2rem;">
                                                <%= p.getGender() %>
                                            </td>
                                            <td style="padding: 1.2rem; color: #666;">
                                                <%= p.getCity() %>
                                            </td>
                                            <td style="padding: 1.2rem;"><span
                                                    style="color: #27ae60; font-weight: 700; font-size: 0.75rem;">ACTIVE</span>
                                            </td>
                                            <td style="padding: 1.2rem; text-align: center;">
                                                <a href="view-profile.jsp?id=<%= p.getUserId() %>"
                                                    class="btn btn-primary"
                                                    style="padding: 7px 15px; font-size: 0.7rem; background: var(--primary); border-radius: 50px;">View</a>
                                            </td>
                                        </tr>
                                        <% } %>
                                </tbody>
                            </table>
                        </div>
                    </main>
                </div>

                <script>
                    function createHeart() {
                        const container = document.getElementById('heartRain');
                        if (!container) return;
                        const heart = document.createElement('div');
                        heart.classList.add('falling-heart');
                        heart.innerHTML = '❤';
                        heart.style.left = Math.random() * 100 + 'vw';
                        heart.style.animationDuration = Math.random() * 5 + 5 + 's';
                        heart.style.opacity = '1';
                        heart.style.fontSize = Math.random() * 15 + 10 + 'px';
                        container.appendChild(heart);
                        setTimeout(() => heart.remove(), 10000);
                    }
                    setInterval(createHeart, 600);
                </script>
            </body>

            </html>