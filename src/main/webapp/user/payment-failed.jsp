<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"USER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } String error=request.getParameter("error"); if
            (error==null) { error="Payment processing failed. Please try again." ; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Payment Failed - SoulNest</title>
                <link rel="stylesheet" href="../css/style.css?v=3.0">
                <link
                    href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Great+Vibes&family=Montserrat:wght@400;700;800&display=swap"
                    rel="stylesheet">
                <style>
                    .failure-container {
                        max-width: 600px;
                        margin: 4rem auto;
                        padding: 3rem;
                        background: white;
                        border-radius: 30px;
                        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
                        text-align: center;
                    }

                    .failure-icon {
                        width: 120px;
                        height: 120px;
                        background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
                        border-radius: 50%;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        margin: 0 auto 2rem;
                        animation: shake 0.5s ease;
                    }

                    @keyframes shake {

                        0%,
                        100% {
                            transform: translateX(0);
                        }

                        10%,
                        30%,
                        50%,
                        70%,
                        90% {
                            transform: translateX(-10px);
                        }

                        20%,
                        40%,
                        60%,
                        80% {
                            transform: translateX(10px);
                        }
                    }

                    .cross-mark {
                        font-size: 4rem;
                        color: white;
                        font-weight: bold;
                    }

                    h1 {
                        color: #ef4444;
                        font-size: 2.5rem;
                        margin-bottom: 0.5rem;
                        font-weight: 800;
                    }

                    .subtitle {
                        color: #666;
                        font-size: 1.1rem;
                        margin-bottom: 2rem;
                    }

                    .error-message {
                        background: #fef2f2;
                        border-left: 4px solid #ef4444;
                        border-radius: 10px;
                        padding: 1.5rem;
                        margin: 2rem 0;
                        text-align: left;
                        color: #991b1b;
                    }

                    .error-message strong {
                        display: block;
                        margin-bottom: 0.5rem;
                        font-size: 1.1rem;
                    }

                    .help-section {
                        background: #f9fafb;
                        border-radius: 15px;
                        padding: 2rem;
                        margin: 2rem 0;
                        text-align: left;
                    }

                    .help-section h3 {
                        color: #1f2937;
                        margin-bottom: 1rem;
                        font-size: 1.2rem;
                    }

                    .help-list {
                        list-style: none;
                        padding: 0;
                    }

                    .help-list li {
                        padding: 0.5rem 0;
                        color: #4b5563;
                        display: flex;
                        align-items: flex-start;
                        gap: 0.5rem;
                    }

                    .help-list li::before {
                        content: '💡';
                        flex-shrink: 0;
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
                        color: #6b7280;
                        border: 2px solid #d1d5db;
                    }

                    .btn-secondary:hover {
                        background: #f9fafb;
                        border-color: #9ca3af;
                        transform: translateY(-2px);
                    }

                    .support-info {
                        margin-top: 2rem;
                        padding: 1.5rem;
                        background: linear-gradient(135deg, #dbeafe 0%, #bfdbfe 100%);
                        border-radius: 15px;
                    }

                    .support-info h4 {
                        color: #1e40af;
                        margin-bottom: 0.5rem;
                    }

                    .support-info p {
                        color: #1e3a8a;
                        margin: 0.3rem 0;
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

                <div class="failure-container">
                    <div class="failure-icon">
                        <div class="cross-mark">✕</div>
                    </div>

                    <h1>Payment Failed</h1>
                    <p class="subtitle">We couldn't process your payment. Don't worry, no amount has been deducted.</p>

                    <div class="error-message">
                        <strong>Error Details:</strong>
                        <%=error%>
                    </div>

                    <div class="help-section">
                        <h3>🔍 Common Reasons for Payment Failure</h3>
                        <ul class="help-list">
                            <li>Insufficient balance in your account</li>
                            <li>Incorrect card details or expired card</li>
                            <li>Payment declined by your bank</li>
                            <li>Network connectivity issues</li>
                            <li>Daily transaction limit exceeded</li>
                            <li>International transactions not enabled</li>
                        </ul>
                    </div>

                    <div class="action-buttons">
                        <a href="plans.jsp" class="btn-primary">Try Again</a>
                        <a href="dashboard.jsp" class="btn-secondary">Go to Dashboard</a>
                    </div>

                    <div class="support-info">
                        <h4>📞 Need Help?</h4>
                        <p><strong>Customer Support:</strong> 1800-123-4567</p>
                        <p><strong>Email:</strong> support@soulnest.com</p>
                        <p><strong>Available:</strong> 24/7</p>
                    </div>

                    <p style="margin-top: 2rem; color: #9ca3af; font-size: 0.9rem;">
                        If the problem persists, please contact your bank or try a different payment method.
                    </p>
                </div>

                <script>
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