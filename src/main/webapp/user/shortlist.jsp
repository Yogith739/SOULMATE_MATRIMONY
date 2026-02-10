<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.*" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"USER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } ShortlistDAO sDAO=new ShortlistDAO(); ProfileDAO pDAO=new
            ProfileDAO(); List<Integer> shortlistedIds = sDAO.getShortlistedUserIds(user.getUserId());
            List<Profile> shortlistedProfiles = new ArrayList<>();
                    for (int id : shortlistedIds) {
                    Profile p = pDAO.getProfileByUserId(id);
                    if (p != null) shortlistedProfiles.add(p);
                    }

                    int navTotal = new MessageDAO().getUnreadCount(user.getUserId()) + new
                    InterestDAO().getReceivedInterests(user.getUserId()).size();
                    %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>Shortlisted Profiles - SoulNest</title>
                        <link rel="stylesheet" href="../css/style.css">
                        <link
                            href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
                            rel="stylesheet">
                        <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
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

                        <div style="max-width: 1200px; margin: 40px auto; padding: 0 20px;">
                            <header style="margin-bottom: 3rem; text-align: center;">
                                <h2
                                    style="font-size: 4rem; font-weight: 400; color: #1a1a1a; margin: 0; font-family: 'Great Vibes', cursive; letter-spacing: 2px;">
                                    My Shortlist</h2>
                                <p style="color: #666; font-size: 1.1rem;">Profiles you have saved for later.</p>
                            </header>

                            <div
                                style="display:grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap:30px;">
                                <% if (!shortlistedProfiles.isEmpty()) { for (Profile p : shortlistedProfiles) { String
                                    pPic=(p.getProfilePhoto() !=null && !p.getProfilePhoto().isEmpty()) ?
                                    request.getContextPath() + "/" + p.getProfilePhoto() : request.getContextPath() +
                                    ("/Male".equalsIgnoreCase(p.getGender()) ? "/images/groom1.jpg"
                                    : "/images/bride1.jpg" ); %>
                                    <div class="profile-card" id="card-<%= p.getUserId() %>"
                                        style="background: white; border-radius: 25px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border: 1px solid #f0f0f0; transition: 0.3s; position: relative;">
                                        <button onclick="removeFromShortlist(<%= p.getUserId() %>)"
                                            style="position: absolute; top: 15px; right: 15px; background: white; border: none; width: 35px; height: 35px; border-radius: 50%; display: flex; align-items: center; justify-content: center; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.1); font-size: 1rem; color: #e63946; z-index: 10;">
                                            ✖
                                        </button>
                                        <div
                                            style="width: 100%; height: 300px; background-image: url('<%= pPic %>'); background-size: cover; background-position: center;">
                                        </div>
                                        <div style="padding: 20px;">
                                            <h3 style="margin-bottom: 5px;">
                                                <%= p.getFullName() %>
                                            </h3>
                                            <p style="color: #666; font-size: 0.9rem; margin-bottom: 15px;">
                                                <%= p.getAge() %> yrs • <%= p.getOccupation() %><br>
                                                        <%= p.getCity() %>, <%= p.getState() %>
                                            </p>
                                            <a href="view-profile.jsp?id=<%= p.getUserId() %>" class="btn btn-primary"
                                                style="display: block; text-align: center; background: #e63946; border: none; border-radius: 12px; padding: 10px;">View
                                                Profile</a>
                                        </div>
                                    </div>
                                    <% } } else { %>
                                        <div style="grid-column: 1/-1; text-align: center; padding: 100px 20px;">
                                            <span style="font-size: 5rem;">❤️</span>
                                            <h3 style="margin-top: 20px;">Your shortlist is empty</h3>
                                            <p style="color: #666;">Start exploring and save profiles you like!</p>
                                            <a href="search.jsp" class="btn btn-primary"
                                                style="margin-top: 20px; display: inline-block;">Find Partners</a>
                                        </div>
                                        <% } %>
                            </div>
                        </div>

                        <script>
                            function removeFromShortlist(targetId) {
                                if (!confirm("Remove from shortlist?")) return;

                                const params = new URLSearchParams();
                                params.append("id", targetId);
                                params.append("action", "remove");

                                fetch("shortlist-action", {
                                    method: "POST",
                                    body: params,
                                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
                                })
                                    .then(res => res.text())
                                    .then(data => {
                                        if (data.trim() === "SUCCESS") {
                                            document.getElementById("card-" + targetId).remove();
                                            if (document.querySelectorAll(".profile-card").length === 0) {
                                                location.reload();
                                            }
                                        } else {
                                            alert("Error: " + data);
                                        }
                                    });
                            }
                        </script>
                    </body>

                    </html>