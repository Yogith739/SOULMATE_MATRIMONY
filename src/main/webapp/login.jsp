<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Login - SoulNest Matrimony</title>
        <link rel="stylesheet" href="css/style.css">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
    </head>

    <body
        style="background: #ffffff; min-height: 100vh; display: flex; align-items: center; justify-content: center; position: relative; overflow: hidden;">
        <style>
            body::before,
            body::after {
                display: none !important;
            }

            .form-container {
                border-top: 5px solid #e63946 !important;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.05) !important;
                border-radius: 20px !important;
            }

            .btn-primary {
                background: #e63946 !important;
                border-radius: 12px !important;
            }

            .form-group input:focus {
                border-color: #e63946 !important;
            }
        </style>
        <div class="form-container">
            <div style="text-align: right; margin-bottom: 1rem;">
                <a href="index.jsp"
                    style="color: #64748b; text-decoration: none; font-weight: 500; font-size: 0.9rem;">🏠 Home</a>
            </div>
            <h2 style="text-align: center; margin-bottom: 2rem;">Welcome Back</h2>
            <%-- Messages --%>
                <% if(request.getParameter("msg") !=null) { %>
                    <div
                        style="background:#e6fffa; color:#234e52; padding:1.2rem; border-radius:15px; margin-bottom:1.5rem; text-align:center; border:1px solid #38b2ac; font-weight:600;">
                        ✨ <%= request.getParameter("msg") %>
                    </div>
                    <% } %>
                        <% if(request.getParameter("error") !=null) { %>
                            <div
                                style="background:#fff5f5; color:#c53030; padding:1.2rem; border-radius:15px; margin-bottom:1.5rem; text-align:center; border:1px solid #f56565; font-weight:600;">
                                ⚠️ <%= request.getParameter("error") %>
                            </div>
                            <% } %>
                                <% if(request.getAttribute("error") !=null) { %>
                                    <div
                                        style="background:#fff5f5; color:#c53030; padding:1.2rem; border-radius:15px; margin-bottom:1.5rem; text-align:center; border:1px solid #f56565; font-weight:600;">
                                        ⚠️ <%= request.getAttribute("error") %>
                                    </div>
                                    <% } %>
                                        <form action="login-action.jsp" method="post">
                                            <div class="form-group"><label>Email ID</label><input type="email"
                                                    name="email" required></div>
                                            <div class="form-group"><label>Password</label><input type="password"
                                                    name="password" required></div>
                                            <div style="text-align: right; margin-bottom: 1rem;"><a
                                                    href="forgot-password.jsp"
                                                    style="color: var(--primary); font-size: 0.9rem; text-decoration: none;">Forgot
                                                    Password?</a></div><button type="submit" class="btn btn-primary"
                                                style="width: 100%; padding: 1rem;">Login</button>
                                        </form>
                                        <p style="text-align: center; margin-top: 1.5rem;">New to SoulNest? <a
                                                href="register.jsp" style="color: var(--primary);">Register Free</a></p>
        </div>
    </body>

    </html>