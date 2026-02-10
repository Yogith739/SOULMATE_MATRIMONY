<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page
        import="com.soulnest.model.User, com.soulnest.model.Subscription, com.soulnest.dao.SubscriptionDAO, java.util.List"
        %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } SubscriptionDAO subDAO=new SubscriptionDAO(); double
            totalRevenue=subDAO.getTotalRevenue(); List<Subscription> allSubs = subDAO.getAllSubscriptions();
            %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Financial Reports - SoulNest Admin</title>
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
                            <li><a href="dashboard.jsp">Stats Overview</a></li>
                            <li><a href="approve-profiles.jsp">Pending Approvals</a></li>
                            <li><a href="photo-approval.jsp">Photo Moderation</a></li>
                            <li><a href="users.jsp">Manage Users</a></li>
                            <li><a href="reports.jsp" class="active">Reports</a></li>
                        </ul>
                    </aside>

                    <main class="main-content">
                        <header style="margin-bottom: 3rem;">
                            <p
                                style="font-family: var(--elegant-font); font-size: 2rem; color: var(--secondary); margin-bottom: -0.5rem;">
                                A Revolution in Love</p>
                            <h2 style="font-size: 3rem; font-weight: 800; color: #1a1a1a; text-transform: uppercase;">
                                Financial Reports</h2>
                        </header>

                        <div
                            style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 1.5rem; margin-bottom: 3rem;">
                            <div
                                style="background: white; padding: 2rem; border-radius: 30px; border: 1px solid #ffe4e6; box-shadow: 0 10px 30px rgba(0,0,0,0.03);">
                                <h4
                                    style="color: #888; text-transform: uppercase; font-size: 0.8rem; letter-spacing: 1px; margin-bottom: 10px;">
                                    Total Revenue</h4>
                                <p
                                    style="font-size: 2.5rem; font-weight: 800; color: var(--secondary); font-family: var(--modern-font);">
                                    ₹<%= String.format("%.2f", totalRevenue) %>
                                </p>
                            </div>
                            <div
                                style="background: white; padding: 2rem; border-radius: 30px; border: 1px solid #ffe4e6; box-shadow: 0 10px 30px rgba(0,0,0,0.03);">
                                <h4
                                    style="color: #888; text-transform: uppercase; font-size: 0.8rem; letter-spacing: 1px; margin-bottom: 10px;">
                                    Total Subscriptions</h4>
                                <p
                                    style="font-size: 2.5rem; font-weight: 800; color: #1a1a1a; font-family: var(--modern-font);">
                                    <%= allSubs.size() %>
                                </p>
                            </div>
                            <div
                                style="background: white; padding: 2rem; border-radius: 30px; border: 1px solid #ffe4e6; box-shadow: 0 10px 30px rgba(0,0,0,0.03);">
                                <h4
                                    style="color: #888; text-transform: uppercase; font-size: 0.8rem; letter-spacing: 1px; margin-bottom: 10px;">
                                    Active Plans</h4>
                                <p
                                    style="font-size: 2.5rem; font-weight: 800; color: #27ae60; font-family: var(--modern-font);">
                                    <%= allSubs.stream().filter(s -> "ACTIVE".equals(s.getStatus())).count() %>
                                </p>
                            </div>
                        </div>

                        <h3 style="margin-bottom: 1.5rem; font-family: var(--modern-font);">Historical Payments</h3>
                        <div
                            style="background: white; border-radius: 30px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.03); border: 1px solid #ffe4e6;">
                            <table style="width: 100%; border-collapse: collapse;">
                                <thead>
                                    <tr
                                        style="background: #fffafa; text-align: left; border-bottom: 1px solid #ffe4e6;">
                                        <th style="padding: 1.2rem; font-size: 0.8rem; color: #888;">DATE</th>
                                        <th style="padding: 1.2rem; font-size: 0.8rem; color: #888;">USER ID</th>
                                        <th style="padding: 1.2rem; font-size: 0.8rem; color: #888;">PLAN</th>
                                        <th style="padding: 1.2rem; font-size: 0.8rem; color: #888;">AMOUNT</th>
                                        <th style="padding: 1.2rem; font-size: 0.8rem; color: #888;">EXPIRY</th>
                                        <th style="padding: 1.2rem; font-size: 0.8rem; color: #888;">STATUS</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for(Subscription s : allSubs) { %>
                                        <tr style="border-bottom: 1px solid #f9f9f9;">
                                            <td style="padding: 1.2rem; font-weight: 600;">
                                                <%= s.getStartDate() %>
                                            </td>
                                            <td style="padding: 1.2rem;">#<%= s.getUserId() %>
                                            </td>
                                            <td style="padding: 1.2rem;"><span
                                                    style="color: var(--secondary); font-weight: 700;">
                                                    <%= s.getPlanName() %>
                                                </span></td>
                                            <td style="padding: 1.2rem; font-weight: 700;">₹<%= s.getAmount() %>
                                            </td>
                                            <td style="padding: 1.2rem; color: #888;">
                                                <%= s.getExpiryDate() %>
                                            </td>
                                            <td style="padding: 1.2rem;">
                                                <span style="padding: 5px 12px; border-radius: 50px; font-size: 0.7rem; font-weight: 700; 
                                        background: <%= " ACTIVE".equals(s.getStatus()) ? "#e6fffa" : "#fff5f5" %>;
                                                    color: <%= "ACTIVE" .equals(s.getStatus()) ? "#234e52" : "#822727"
                                                        %>;">
                                                        <%= s.getStatus() %>
                                                </span>
                                            </td>
                                        </tr>
                                        <% } %>
                                            <% if(allSubs.isEmpty()) { %>
                                                <tr>
                                                    <td colspan="6"
                                                        style="padding: 3rem; text-align: center; color: #aaa; font-family: var(--elegant-font); font-size: 1.5rem;">
                                                        No payments received yet.</td>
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