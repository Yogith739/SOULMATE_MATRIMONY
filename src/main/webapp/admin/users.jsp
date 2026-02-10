<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.User, com.soulnest.model.Profile, com.soulnest.dao.ProfileDAO, java.util.List"
        %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } ProfileDAO profileDAO=new ProfileDAO(); List<Profile>
            allProfiles = profileDAO.getAllProfiles();
            %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Manage Users - SoulNest Admin</title>
                <link rel="stylesheet" href="../css/style.css?v=3.0">
                <link
                    href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Great+Vibes&family=Montserrat:wght@400;700;800&display=swap"
                    rel="stylesheet">
            </head>

            <body class="dashboard-body">
                <!-- Live Falling Hearts Decoration -->
                <div class="heart-rain" id="heartRain"></div>

                <nav>
                    <div class="logo">soul<span>nest</span> Admin</div>
                    <div class="auth-buttons" style="display: flex; align-items: center; gap: 20px;">
                        <span style="color: #666; font-size: 0.9rem; font-family: var(--modern-font);">Admin Control
                            Panel</span>
                        <a href="../logout" class="btn btn-primary"
                            style="background:#e53e3e; border:none; padding: 0.6rem 1.5rem;">Logout</a>
                    </div>
                </nav>

                <div class="dashboard-grid">
                    <aside class="sidebar">
                        <div
                            style="font-family: var(--elegant-font); font-size: 2rem; color: var(--secondary); margin-bottom: 0.5rem; padding: 0 1.5rem;">
                            Admin Menu</div>
                        <ul>
                            <li><a href="../index.jsp">🏠 Website Home</a></li>
                            <li><a href="dashboard.jsp">Stats Overview</a></li>
                            <li><a href="approve-profiles.jsp">Pending Approvals</a></li>
                            <li><a href="photo-approval.jsp">Photo Moderation</a></li>
                            <li><a href="users.jsp" class="active">Manage Users</a></li>
                            <li><a href="reports.jsp">Reports</a></li>
                        </ul>
                    </aside>

                    <main class="main-content">
                        <header style="margin-bottom: 3rem; text-align: left;">
                            <p
                                style="font-family: var(--elegant-font); font-size: 2rem; color: var(--secondary); margin-bottom: -0.5rem;">
                                A Revolution in Love</p>
                            <h2
                                style="font-size: 3rem; font-weight: 800; color: #1a1a1a; text-transform: uppercase; letter-spacing: -1px; line-height: 1;">
                                User Management</h2>
                            <p style="color: #666; margin-top: 10px;">Efficiently manage and verify your growing
                                community.</p>
                        </header>

                        <% String msg=request.getParameter("msg"); if(msg !=null) { %>
                            <div
                                style="background: #e6fffa; color: #234e52; padding: 1rem 1.5rem; border-radius: 15px; margin-bottom: 2rem; border-left: 5px solid #38b2ac; font-family: var(--modern-font); font-weight: 600;">
                                ✅ <%= msg %>
                            </div>
                            <% } %>

                                <% String error=request.getParameter("error"); if(error !=null) { %>
                                    <div
                                        style="background: #fff5f5; color: #822727; padding: 1rem 1.5rem; border-radius: 15px; margin-bottom: 2rem; border-left: 5px solid #e53e3e; font-family: var(--modern-font); font-weight: 600;">
                                        ❌ <%= error %>
                                    </div>
                                    <% } %>

                                        <div
                                            style="background: white; border-radius: 40px; overflow: hidden; box-shadow: 0 15px 40px rgba(0,0,0,0.04); border: 1px solid #ffe4e6;">
                                            <table style="width: 100%; border-collapse: collapse;">
                                                <thead>
                                                    <tr
                                                        style="background: #fffafa; text-align: left; border-bottom: 2px solid #ffe4e6;">
                                                        <th
                                                            style="padding: 1.5rem; font-family: var(--modern-font); color: #1a1a1a; font-size: 0.8rem; letter-spacing: 1px;">
                                                            UID</th>
                                                        <th
                                                            style="padding: 1.5rem; font-family: var(--modern-font); color: #1a1a1a; font-size: 0.8rem; letter-spacing: 1px;">
                                                            MEMBER DETAILS</th>
                                                        <th
                                                            style="padding: 1.5rem; font-family: var(--modern-font); color: #1a1a1a; font-size: 0.8rem; letter-spacing: 1px;">
                                                            GENDER</th>
                                                        <th
                                                            style="padding: 1.5rem; font-family: var(--modern-font); color: #1a1a1a; font-size: 0.8rem; letter-spacing: 1px;">
                                                            LOCATION</th>
                                                        <th
                                                            style="padding: 1.5rem; font-family: var(--modern-font); color: #1a1a1a; font-size: 0.8rem; letter-spacing: 1px;">
                                                            VERIFICATION</th>
                                                        <th
                                                            style="padding: 1.5rem; font-family: var(--modern-font); color: #1a1a1a; font-size: 0.8rem; letter-spacing: 1px;">
                                                            ACTIONS</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% for(Profile p : allProfiles) { %>
                                                        <tr style="border-bottom: 1px solid #fcf2f2;">
                                                            <td style="padding: 1.5rem; color: #888; font-weight: 600;">
                                                                #<%= p.getUserId() %>
                                                            </td>
                                                            <td style="padding: 1.5rem;">
                                                                <div
                                                                    style="display: flex; align-items: center; gap: 15px;">
                                                                    <img src="../<%= p.getProfilePhoto() %>"
                                                                        style="width: 50px; height: 50px; border-radius: 15px; object-fit: cover; border: 2px solid #fff; box-shadow: 0 4px 10px rgba(0,0,0,0.1);"
                                                                        onerror="this.src='../images/default-profile.png'">
                                                                    <div>
                                                                        <div
                                                                            style="font-weight: 800; color: #1a1a1a; font-family: var(--modern-font);">
                                                                            <%= p.getFullName() %>
                                                                        </div>
                                                                        <div style="font-size: 0.8rem; color: #999;">
                                                                            <%= p.getOccupation() %>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                            <td style="padding: 1.5rem; font-weight: 600; color: #555;">
                                                                <%= p.getGender() %>
                                                            </td>
                                                            <td style="padding: 1.5rem; color: #555;">
                                                                <%= p.getCity() %>
                                                            </td>
                                                            <td style="padding: 1.5rem;">
                                                                <% if(p.isVerified()) { %>
                                                                    <a href="verify-profile-action.jsp?id=<%= p.getUserId() %>&status=false"
                                                                        style="padding: 8px 15px; background: #e6fffa; color: #234e52; border-radius: 50px; text-decoration: none; font-size: 0.75rem; font-weight: 700; display: inline-flex; align-items: center; gap: 5px;">
                                                                        VERIFIED <span
                                                                            style="font-size: 1rem;">✅</span></a>
                                                                    <% } else { %>
                                                                        <a href="verify-profile-action.jsp?id=<%= p.getUserId() %>&status=true"
                                                                            style="padding: 8px 15px; background: #fff5f5; color: #822727; border-radius: 50px; text-decoration: none; font-size: 0.75rem; font-weight: 700; display: inline-flex; align-items: center; gap: 5px;">
                                                                            UNVERIFIED <span
                                                                                style="font-size: 1rem;">⚠️</span></a>
                                                                        <% } %>
                                                            </td>
                                                            <td style="padding: 1.5rem;">
                                                                <div style="display: flex; gap: 10px;">
                                                                    <a href="view-profile.jsp?id=<%= p.getUserId() %>"
                                                                        class="btn btn-primary"
                                                                        style="padding: 8px 15px; font-size: 0.7rem; border-radius: 50px; background: var(--primary);">View</a>
                                                                    <button
                                                                        style="padding: 8px 15px; background: #f1f1f1; color: #e53e3e; border: none; border-radius: 50px; cursor: pointer; font-size: 0.7rem; font-weight: 700; font-family: var(--modern-font);">BLOCK</button>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <% } %>
                                                            <% if(allProfiles.isEmpty()) { %>
                                                                <tr>
                                                                    <td colspan="6"
                                                                        style="padding: 4rem; text-align: center; color: #999; font-family: var(--elegant-font); font-size: 2rem;">
                                                                        No members found yet.</td>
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
                        heart.style.opacity = Math.random() * 0.3 + 0.1;
                        heart.style.fontSize = Math.random() * 15 + 10 + 'px';
                        container.appendChild(heart);
                        setTimeout(() => heart.remove(), 10000);
                    }
                    setInterval(createHeart, 600);
                </script>
            </body>

            </html>