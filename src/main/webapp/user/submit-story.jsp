<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.*" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"USER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } int navTotal=new
            MessageDAO().getUnreadCount(user.getUserId()) + new
            InterestDAO().getReceivedInterests(user.getUserId()).size(); %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>Share Success Story - SoulNest</title>
                <link rel="stylesheet" href="../css/style.css">
                <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
                    rel="stylesheet">
                <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
                <style>
                    .story-container {
                        max-width: 800px;
                        margin: 50px auto;
                        background: white;
                        padding: 40px;
                        border-radius: 30px;
                        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.1);
                    }

                    .form-group {
                        margin-bottom: 25px;
                    }

                    .form-group label {
                        display: block;
                        font-weight: 600;
                        margin-bottom: 10px;
                        color: #1a1a1a;
                    }

                    .form-control {
                        width: 100%;
                        padding: 15px;
                        border: 2px solid #edf2f7;
                        border-radius: 12px;
                        font-family: inherit;
                        transition: 0.3s;
                    }

                    .form-control:focus {
                        border-color: #e63946;
                        outline: none;
                        box-shadow: 0 5px 15px rgba(230, 57, 70, 0.1);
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

                <div class="story-container">
                    <header style="text-align: center; margin-bottom: 40px;">
                        <h2 style="font-size: 3.5rem; font-family: 'Great Vibes', cursive; color: #1a1a1a; margin: 0;">
                            Share Your Joy</h2>
                        <p style="color: #666;">Found your soulmate on SoulNest? Tell us your story!</p>
                    </header>

                    <% if (request.getParameter("msg") !=null) { %>
                        <div
                            style="background: #c6f6d5; color: #22543d; padding: 15px; border-radius: 12px; margin-bottom: 25px; text-align: center; font-weight: 600;">
                            <%= request.getParameter("msg") %>
                        </div>
                        <% } %>

                            <form action="submit-story" method="post" enctype="multipart/form-data">
                                <div class="form-group">
                                    <label>Partner's Name</label>
                                    <input type="text" name="partnerName" class="form-control"
                                        placeholder="Who did you find?" required>
                                </div>

                                <div class="form-group">
                                    <label>Your Story</label>
                                    <textarea name="story" class="form-control" rows="6"
                                        placeholder="Tell us how you met, your first conversation, and your journey..."
                                        required></textarea>
                                </div>

                                <div class="form-group">
                                    <label>A Happy Photo (Optional)</label>
                                    <input type="file" name="photo" class="form-control" accept="image/*">
                                    <p style="font-size: 0.8rem; color: #718096; margin-top: 5px;">A picture of you
                                        together makes the story more beautiful!</p>
                                </div>

                                <button type="submit" class="btn btn-primary"
                                    style="width: 100%; padding: 15px; background: #e63946; border: none; border-radius: 15px; font-size: 1.1rem; font-weight: 700;">Submit
                                    Success Story</button>
                            </form>
                </div>
            </body>

            </html>