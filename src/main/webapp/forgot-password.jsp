<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Forgot Password - SoulNest</title>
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
            <h2 style="text-align: center; margin-bottom: 2rem;">Forgot Password</h2>
            <% String error=request.getParameter("error"); if (error !=null) { %>
                <p style="color: red; text-align: center;">
                    <%= error %>
                </p>
                <% } %>
                    <form action="forgot-password-action.jsp" method="post">
                        <div class="form-group">
                            <label for="email">Enter your registerd Email ID</label>
                            <input type="email" id="email" name="email" required placeholder="Enter your email">
                        </div>
                        <button type="submit" class="btn btn-primary" style="width: 100%;">Reset Password</button>
                    </form>
        </div>
    </body>

    </html>