<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"USER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } String txnId=request.getParameter("txnId"); String
            plan=request.getParameter("plan"); String amount=request.getParameter("amount"); String
            method=request.getParameter("method"); if (txnId==null) { response.sendRedirect("plans.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Payment Successful - SoulNest</title>
                <link rel="stylesheet" href="../css/style.css?v=3.0">
                <link
                    href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Great+Vibes&family=Montserrat:wght@400;700;800&display=swap"
                    rel="stylesheet">
                <style>
                    .success-container {
                        max-width: 600px;
                        margin: 4rem auto;
                        padding: 3rem;
                        background: white;
                        border-radius: 30px;
                        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
                        text-align: center;
                    }

                    .success-icon {
                        width: 120px;
                        height: 120px;
                        background: linear-gradient(135deg, #10b981 0%, #059669 100%);
                        border-radius: 50%;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        margin: 0 auto 2rem;
                        animation: scaleIn 0.5s ease;
                    }

                    @keyframes scaleIn {
                        from {
                            transform: scale(0);
                        }

                        to {
                            transform: scale(1);
                        }
                    }

                    .checkmark {
                        font-size: 4rem;
                        color: white;
                        animation: checkmark 0.8s ease 0.3s both;
                    }

                    @keyframes checkmark {
                        0% {
                            transform: scale(0) rotate(-45deg);
                            opacity: 0;
                        }

                        50% {
                            transform: scale(1.2) rotate(0deg);
                            opacity: 1;
                        }

                        100% {
                            transform: scale(1) rotate(0deg);
                            opacity: 1;
                        }
                    }

                    h1 {
                        color: #10b981;
                        font-size: 2.5rem;
                        margin-bottom: 0.5rem;
                        font-weight: 800;
                    }

                    .subtitle {
                        color: #666;
                        font-size: 1.1rem;
                        margin-bottom: 2rem;
                    }

                    .transaction-details {
                        background: #f9fafb;
                        border-radius: 15px;
                        padding: 2rem;
                        margin: 2rem 0;
                        text-align: left;
                    }

                    .detail-row {
                        display: flex;
                        justify-content: space-between;
                        padding: 0.8rem 0;
                        border-bottom: 1px solid #e5e7eb;
                    }

                    .detail-row:last-child {
                        border-bottom: none;
                    }

                    .detail-label {
                        color: #6b7280;
                        font-weight: 500;
                    }

                    .detail-value {
                        color: #1f2937;
                        font-weight: 600;
                    }

                    .txn-id {
                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                        -webkit-background-clip: text;
                        -webkit-text-fill-color: transparent;
                        background-clip: text;
                        font-family: monospace;
                        font-size: 1.1rem;
                    }

                    .action-buttons {
                        display: flex;
                        gap: 1rem;
                        margin-top: 2rem;
                    }

                    .btn-primary,
                    .btn-secondary {
                        flex: 1;
                        padding: 1rem;
                        border-radius: 12px;
                        font-weight: 600;
                        text-decoration: none;
                        display: inline-block;
                        transition: all 0.3s ease;
                    }

                    .btn-primary {
                        background: linear-gradient(135deg, #e53e3e 0%, #c53030 100%);
                        color: white;
                    }

                    .btn-primary:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 10px 25px rgba(229, 62, 62, 0.3);
                    }

                    .btn-secondary {
                        background: white;
                        color: #e53e3e;
                        border: 2px solid #e53e3e;
                    }

                    .btn-secondary:hover {
                        background: #fff5f5;
                        transform: translateY(-2px);
                    }

                    .confetti {
                        position: fixed;
                        width: 10px;
                        height: 10px;
                        background: #f0f;
                        position: absolute;
                        animation: confetti-fall 3s linear infinite;
                    }

                    @keyframes confetti-fall {
                        to {
                            transform: translateY(100vh) rotate(360deg);
                            opacity: 0;
                        }
                    }

                    .features-unlocked {
                        background: linear-gradient(135deg, #fef3c7 0%, #fde68a 100%);
                        border-radius: 15px;
                        padding: 1.5rem;
                        margin-top: 2rem;
                    }

                    .features-unlocked h3 {
                        color: #92400e;
                        margin-bottom: 1rem;
                        font-size: 1.2rem;
                    }

                    .features-list {
                        list-style: none;
                        padding: 0;
                        text-align: left;
                    }

                    .features-list li {
                        padding: 0.5rem 0;
                        color: #78350f;
                        display: flex;
                        align-items: center;
                        gap: 0.5rem;
                    }

                    .features-list li::before {
                        content: '✨';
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
                        <li><a href="plans.jsp">Membership</a></li>
                    </ul>
                    <div class="auth-buttons">
                        <a href="../logout" class="btn btn-primary" style="background:#e53e3e; border:none;">Logout</a>
                    </div>
                </nav>

                <div class="success-container">
                    <div class="success-icon">
                        <div class="checkmark">✓</div>
                    </div>

                    <h1>Payment Successful!</h1>
                    <p class="subtitle">Congratulations! Your <%=plan%> membership is now active.</p>

                    <div class="transaction-details">
                        <div class="detail-row">
                            <span class="detail-label">Transaction ID</span>
                            <span class="detail-value txn-id">
                                <%=txnId%>
                            </span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Plan</span>
                            <span class="detail-value">
                                <%=plan%> Membership
                            </span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Amount Paid</span>
                            <span class="detail-value">₹<%=amount%></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Payment Method</span>
                            <span class="detail-value" style="text-transform: uppercase;">
                                <%=method%>
                            </span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Status</span>
                            <span class="detail-value" style="color: #10b981;">✓ Completed</span>
                        </div>
                    </div>

                    <div class="features-unlocked">
                        <h3>🎉 Features Unlocked</h3>
                        <ul class="features-list">
                            <% if ("Spark".equals(plan)) { %>
                                <li>Send 10 Interests</li>
                                <li>View 5 Contact Details</li>
                                <li>Basic Profile Search</li>
                                <li>Verified Badge</li>
                                <% } else if ("Affinity".equals(plan)) { %>
                                    <li>Unlimited Interests</li>
                                    <li>View 50 Contact Details</li>
                                    <li>Advanced Chat Access</li>
                                    <li>Profile Refresh Monthly</li>
                                    <% } else if ("Eternal".equals(plan)) { %>
                                        <li>Unlimited Contact Details</li>
                                        <li>Priority Search Listing</li>
                                        <li>AI Match Recommendations</li>
                                        <li>Premium Support 24/7</li>
                                        <% } else if ("Imperial".equals(plan)) { %>
                                            <li>Dedicated Relationship Manager</li>
                                            <li>Private Profile Mode</li>
                                            <li>Home Visit Verification</li>
                                            <li>Elite Match Introductions</li>
                                            <% } %>
                        </ul>
                    </div>

                    <div class="action-buttons">
                        <a href="dashboard.jsp" class="btn-primary">Go to Dashboard</a>
                        <a href="search.jsp" class="btn-secondary">Find Matches</a>
                    </div>

                    <p style="margin-top: 2rem; color: #9ca3af; font-size: 0.9rem;">
                        A confirmation email has been sent to your registered email address.
                    </p>
                </div>

                <script>
                    // Create confetti effect
                    function createConfetti() {
                        const colors = ['#ff6b6b', '#4ecdc4', '#45b7d1', '#f9ca24', '#6c5ce7', '#fd79a8'];
                        for (let i = 0; i < 50; i++) {
                            setTimeout(() => {
                                const confetti = document.createElement('div');
                                confetti.style.position = 'fixed';
                                confetti.style.left = Math.random() * 100 + 'vw';
                                confetti.style.top = '-10px';
                                confetti.style.width = '10px';
                                confetti.style.height = '10px';
                                confetti.style.backgroundColor = colors[Math.floor(Math.random() * colors.length)];
                                confetti.style.animation = `confetti-fall ${2 + Math.random() * 2}s linear`;
                                confetti.style.opacity = '1';
                                document.body.appendChild(confetti);

                                setTimeout(() => confetti.remove(), 4000);
                            }, i * 30);
                        }
                    }

                    // Trigger confetti on page load
                    window.addEventListener('load', createConfetti);

                    // Heart rain animation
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