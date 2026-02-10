<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.User, com.soulnest.model.Profile, com.soulnest.dao.ProfileDAO" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"USER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } ProfileDAO profileDAO=new ProfileDAO(); Profile
            profile=profileDAO.getProfileByUserId(user.getUserId()); %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Membership Plans - SoulNest</title>
                <link rel="stylesheet" href="../css/style.css?v=3.0">
                <link
                    href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Great+Vibes&family=Montserrat:wght@400;700;800&display=swap"
                    rel="stylesheet">
                <style>
                    .pricing-grid {
                        display: grid;
                        grid-template-columns: repeat(4, 1fr);
                        gap: 1.5rem;
                        margin-top: 3rem;
                    }

                    .pricing-card {
                        background: white;
                        border-radius: 30px;
                        padding: 2.5rem 1.5rem;
                        text-align: center;
                        border: 2px solid #ffe4e6;
                        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                        position: relative;
                        overflow: hidden;
                        box-shadow: 0 10px 30px rgba(229, 62, 62, 0.05);
                        display: flex;
                        flex-direction: column;
                    }

                    .pricing-card:hover {
                        transform: translateY(-10px);
                        border-color: var(--secondary);
                        box-shadow: 0 20px 40px rgba(229, 62, 62, 0.1);
                    }

                    .pricing-card.featured {
                        border-color: var(--secondary);
                        border-width: 3px;
                        transform: scale(1.02);
                        z-index: 2;
                        box-shadow: 0 20px 50px rgba(229, 62, 62, 0.15);
                    }

                    .pricing-card.featured .badge {
                        position: absolute;
                        top: 15px;
                        right: -35px;
                        background: var(--secondary);
                        color: white;
                        padding: 5px 40px;
                        transform: rotate(45deg);
                        font-size: 0.7rem;
                        font-weight: 700;
                        text-transform: uppercase;
                    }

                    .plan-name {
                        font-family: var(--elegant-font);
                        font-size: 2rem;
                        color: var(--secondary);
                        margin-bottom: 0.5rem;
                    }

                    .plan-price {
                        font-size: 2.2rem;
                        font-weight: 800;
                        color: #1a1a1a;
                        font-family: var(--modern-font);
                        margin-bottom: 1.5rem;
                    }

                    .plan-price span {
                        font-size: 0.8rem;
                        color: #888;
                        font-weight: 400;
                        display: block;
                        margin-top: -5px;
                    }

                    .plan-features {
                        list-style: none;
                        margin-bottom: 2rem;
                        text-align: left;
                        padding: 0;
                        flex-grow: 1;
                    }

                    .plan-features li {
                        padding: 8px 0;
                        color: #555;
                        display: flex;
                        align-items: center;
                        gap: 8px;
                        font-size: 0.85rem;
                    }

                    .plan-features li::before {
                        content: '❤';
                        color: var(--secondary);
                        font-size: 0.7rem;
                    }
                </style>
            </head>

            <body class="dashboard-body">
                <div class="heart-rain" id="heartRain"></div>

                <nav>
                    <div class="logo">soul<span>nest</span></div>
                    <ul>
                        <li><a href="../index.jsp">Home</a></li>
                        <li><a href="dashboard.jsp">Dashboard</a></li>
                        <li><a href="search.jsp">Search</a></li>
                        <li><a href="interests.jsp">Messages & Interests</a></li>
                        <li><a href="plans.jsp" class="active">Membership</a></li>
                    </ul>
                    <div class="auth-buttons">
                        <a href="../logout" class="btn btn-primary" style="background:#e53e3e; border:none;">Logout</a>
                    </div>
                </nav>

                <main class="main-content" style="max-width: 1400px; margin: 0 auto; padding: 4rem 1.5rem;">
                    <% String errorMsg=request.getParameter("error"); String successMsg=request.getParameter("msg"); %>

                        <% if (errorMsg !=null && !errorMsg.isEmpty()) { %>
                            <div
                                style="background: #fee; border-left: 4px solid #e53e3e; padding: 1rem 1.5rem; margin-bottom: 2rem; border-radius: 8px; color: #c53030;">
                                <strong>❌ Error:</strong>
                                <%= errorMsg %>
                            </div>
                            <% } %>

                                <% if (successMsg !=null && !successMsg.isEmpty()) { %>
                                    <div
                                        style="background: #e6fffa; border-left: 4px solid #38b2ac; padding: 1rem 1.5rem; margin-bottom: 2rem; border-radius: 8px; color: #234e52;">
                                        <strong>✅ Success:</strong>
                                        <%= successMsg %>
                                    </div>
                                    <% } %>

                                        <header style="text-align: center; margin-bottom: 4rem;">
                                            <p
                                                style="font-family: var(--elegant-font); font-size: 2.5rem; color: var(--secondary); margin-bottom: -0.5rem;">
                                                Affordable Love, Premium Connections</p>
                                            <h1
                                                style="font-size: 3.5rem; font-weight: 800; color: #1a1a1a; text-transform: uppercase; letter-spacing: -1px; line-height: 1;">
                                                CHOOSE YOUR PLAN</h1>
                                            <div class="section-divider"><span>❤❤❤</span></div>
                                            <p
                                                style="color: #666; font-size: 1.1rem; max-width: 600px; margin: 1.5rem auto;">
                                                Unlock premium
                                                features starting from just ₹199. Find your soulmate with SoulNest.</p>
                                        </header>

                                        <div class="pricing-grid">
                                            <!-- Starter Plan -->
                                            <div class="pricing-card">
                                                <div class="plan-name">Spark</div>
                                                <div class="plan-price">₹199<span> / 1 Month</span></div>
                                                <ul class="plan-features">
                                                    <li>Send 10 Interests</li>
                                                    <li>View 5 Contact Details</li>
                                                    <li>Basic Profile Search</li>
                                                    <li>Verified Badge</li>
                                                    <li>Email Support</li>
                                                </ul>
                                                <a href="subscribe-action.jsp?plan=Spark&price=199&months=1"
                                                    class="btn btn-primary"
                                                    style="width: 100%; font-size: 0.8rem; padding: 0.8rem;">Start
                                                    Spark</a>
                                            </div>

                                            <!-- Basic Plan -->
                                            <div class="pricing-card">
                                                <div class="plan-name">Affinity</div>
                                                <div class="plan-price">₹1,499<span> / 3 Months</span></div>
                                                <ul class="plan-features">
                                                    <li>Unlimited Interests</li>
                                                    <li>View 50 Contact Details</li>
                                                    <li>Advanced Chat Access</li>
                                                    <li>Profile Refresh Monthly</li>
                                                    <li>Standard Support</li>
                                                </ul>
                                                <a href="subscribe-action.jsp?plan=Affinity&price=1499&months=3"
                                                    class="btn btn-primary"
                                                    style="width: 100%; font-size: 0.8rem; padding: 0.8rem;">Get
                                                    Affinity</a>
                                            </div>

                                            <!-- Premium Plan -->
                                            <div class="pricing-card featured">
                                                <div class="badge">Best Value</div>
                                                <div class="plan-name">Eternal</div>
                                                <div class="plan-price">₹3,999<span> / 6 Months</span></div>
                                                <ul class="plan-features">
                                                    <li>Everything in Affinity</li>
                                                    <li>Unlimited Contact Details</li>
                                                    <li>Priority Search Listing</li>
                                                    <li>AI Match Recommendations</li>
                                                    <li>Premium Support 24/7</li>
                                                </ul>
                                                <a href="subscribe-action.jsp?plan=Eternal&price=3999&months=6"
                                                    class="btn btn-primary"
                                                    style="width: 100%; height: 50px; font-size: 0.9rem; padding: 0.8rem;">Choose
                                                    Eternal</a>
                                            </div>

                                            <!-- Elite Plan -->
                                            <div class="pricing-card">
                                                <div class="plan-name">Imperial</div>
                                                <div class="plan-price">₹7,999<span> / 12 Months</span></div>
                                                <ul class="plan-features">
                                                    <li>Everything in Eternal</li>
                                                    <li>Dedicated Relationship Manager</li>
                                                    <li>Private Profile Mode</li>
                                                    <li>Home Visit Verification</li>
                                                    <li>Elite Match Introductions</li>
                                                </ul>
                                                <a href="subscribe-action.jsp?plan=Imperial&price=7999&months=12"
                                                    class="btn btn-primary"
                                                    style="width: 100%; font-size: 0.8rem; padding: 0.8rem;">Go
                                                    Imperial</a>
                                            </div>
                                        </div>
                </main>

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