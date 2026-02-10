<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Reset Password - SoulNest</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body style="background-color: #f8f9fa;">
        <nav>
            <div class="logo">soul<span>nest</span></div>
            <ul>
                <li><a href="index.jsp">Home</a></li>
                <li><a href="login.jsp">Login</a></li>
            </ul>
        </nav>
        <div class="form-container" style="max-width: 400px; margin-top: 100px;">
            <h2 style="text-align: center; margin-bottom: 2rem;">Reset Password</h2>

            <% String email=(String) request.getAttribute("email"); // Also check param if we redirected if(email==null)
                email=request.getParameter("email"); if(email==null || email.trim().isEmpty()){
                response.sendRedirect("forgot-password.jsp"); return; } %>

                <form action="reset-password-action.jsp" method="post">
                    <input type="hidden" name="email" value="<%= email %>">
                    <div class="form-group">
                        <label for="password">New Password</label>
                        <input type="password" id="password" name="password" required placeholder="Enter new password">
                    </div>
                    <div class="form-group">
                        <label for="confirmPassword">Confirm Password</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" required
                            placeholder="Confirm new password">
                    </div>
                    <button type="submit" class="btn btn-primary" style="width: 100%;">Update Password</button>
                </form>
        </div>
    </body>

    </html>