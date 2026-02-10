<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.*" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"USER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } ProfileDAO profileDAO=new ProfileDAO(); Profile
            userProfile=profileDAO.getProfileByUserId(user.getUserId()); String gender=request.getParameter("gender");
            String religion=request.getParameter("religion"); String city=request.getParameter("city"); String
            minAgeStr=request.getParameter("minAge"); String maxAgeStr=request.getParameter("maxAge"); int
            minAge=(minAgeStr !=null && !minAgeStr.isEmpty()) ? Integer.parseInt(minAgeStr) : -1; int maxAge=(maxAgeStr
            !=null && !maxAgeStr.isEmpty()) ? Integer.parseInt(maxAgeStr) : -1; if (gender==null || gender.isEmpty()) {
            gender=(userProfile !=null && "Female" .equalsIgnoreCase(userProfile.getGender())) ? "Male" : "Female" ; }
            List<Profile> results = profileDAO.searchProfiles(gender, religion, null, city, minAge, maxAge,
            user.getUserId());
            String oppositeGender = (userProfile != null && "Female".equalsIgnoreCase(userProfile.getGender())) ? "Male"
            : "Female";
            ShortlistDAO sDAO = new ShortlistDAO();
            List<Integer> shortlistedIds = sDAO.getShortlistedUserIds(user.getUserId());
                MessageDAO mDAO = new MessageDAO();
                InterestDAO iDAO = new InterestDAO();
                int navTotal = mDAO.getUnreadCount(user.getUserId()) +
                iDAO.getReceivedInterests(user.getUserId()).size();
                %>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <title>Find Partners - SoulNest</title>
                    <link rel="stylesheet" href="../css/style.css">
                    <link
                        href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
                        rel="stylesheet">
                    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
                    <style>
                        .dashboard-grid {
                            display: grid;
                            grid-template-columns: 340px 1fr;
                            gap: 30px;
                            max-width: 1400px;
                            margin: 0 auto;
                            padding: 40px 20px;
                            align-items: start;
                        }

                        .sidebar-premium {
                            background: rgba(255, 255, 255, 0.9);
                            border-radius: 30px;
                            padding: 25px;
                            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.05);
                            border: 1px solid rgba(255, 255, 255, 0.8);
                            backdrop-filter: blur(10px);
                            position: sticky;
                            top: 100px;
                        }

                        .sidebar-link {
                            text-decoration: none;
                            color: #4a5568;
                            padding: 12px 20px;
                            border-radius: 12px;
                            display: flex;
                            align-items: center;
                            justify-content: space-between;
                            font-weight: 500;
                            transition: 0.3s;
                            margin-bottom: 5px;
                        }

                        .sidebar-link:hover {
                            background: rgba(230, 57, 70, 0.05);
                            color: #e63946;
                        }

                        .sidebar-link.active {
                            background: #e63946;
                            color: white !important;
                            box-shadow: 0 8px 15px rgba(230, 57, 70, 0.2);
                        }

                        .filter-card {
                            background: white;
                            padding: 25px;
                            border-radius: 25px;
                            border: 1px solid #f0f0f0;
                            margin-bottom: 25px;
                            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.02);
                        }

                        .profile-card {
                            background: white;
                            border-radius: 30px;
                            overflow: hidden;
                            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.02);
                            border: 1px solid #f0f0f0;
                            transition: 0.3s;
                        }

                        .profile-card:hover {
                            transform: translateY(-8px);
                            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.08);
                        }

                        .profile-img {
                            width: 100%;
                            height: 350px;
                            background-size: cover;
                            background-position: center;
                        }

                        .profile-info {
                            padding: 25px;
                            text-align: center;
                        }

                        .form-input {
                            width: 100%;
                            padding: 12px 18px;
                            border: 2px solid #f7fafc;
                            border-radius: 12px;
                            background: #fafafa;
                            margin-top: 8px;
                            font-family: inherit;
                            transition: 0.3s;
                        }

                        .form-input:focus {
                            border-color: #e63946;
                            background: white;
                            outline: none;
                        }
                    </style>
                </head>

                <body class="dashboard-body">
                    <nav>
                        <div class="logo">soul<span>nest</span></div>
                        <ul style="display:flex; list-style:none; gap:20px;">
                            <li><a href="../index.jsp">Home</a></li>
                            <li><a href="dashboard.jsp">Dashboard</a></li>
                            <li><a href="search.jsp" class="active">Search</a></li>
                            <li><a href="interests.jsp">Inbox <% if(navTotal> 0) { %><span
                                            style="background:#e53e3e; color:white; padding:2px 8px; border-radius:10px; font-size:0.75rem;">
                                            <%= navTotal %>
                                        </span>
                                        <% } %></a></li>
                        </ul>
                        <div class="auth-buttons"><a href="../logout" class="btn btn-primary"
                                style="background:#e63946; border:none; border-radius:12px;">Logout</a></div>
                    </nav>
                    <div class="dashboard-grid">
                        <aside class="sidebar-premium">
                            <div class="filter-card">
                                <h3
                                    style="font-size:1.1rem; font-weight:800; margin-bottom:15px; color:#1a1a1a; border-bottom:3px solid #e63946; padding-bottom:8px; display:inline-block;">
                                    FILTERS</h3>
                                <form action="search.jsp" method="get">
                                    <div style="margin-bottom:15px;"><label
                                            style="font-size:0.85rem; font-weight:600; color:#4a5568;">Gender</label><select
                                            name="gender" class="form-input">
                                            <option value="Female" <%="Female" .equals(gender)?"selected":""%>>Brides
                                            </option>
                                            <option value="Male" <%="Male" .equals(gender)?"selected":""%>>Grooms
                                            </option>
                                        </select></div>
                                    <div style="margin-bottom:15px;"><label
                                            style="font-size:0.85rem; font-weight:600; color:#4a5568;">Religion</label><input
                                            type="text" name="religion" value="<%= religion!=null?religion:"" %>"
                                            class="form-input" placeholder="e.g. Hindu"></div>
                                    <div style="display: flex; gap: 10px; margin-bottom: 15px;">
                                        <div style="flex: 1;"><label
                                                style="font-size:0.85rem; font-weight:600; color:#4a5568;">Min
                                                Age</label>
                                            <input type="number" name="minAge" value="<%= minAge > 0 ? minAge : "" %>"
                                                class="form-input" placeholder="18">
                                        </div>
                                        <div style="flex: 1;"><label
                                                style="font-size:0.85rem; font-weight:600; color:#4a5568;">Max
                                                Age</label>
                                            <input type="number" name="maxAge" value="<%= maxAge > 0 ? maxAge : "" %>"
                                                class="form-input" placeholder="50">
                                        </div>
                                    </div>
                                    <div style="margin-bottom:20px;"><label
                                            style="font-size:0.85rem; font-weight:600; color:#4a5568;">City</label><input
                                            type="text" name="city" value="<%= city!=null?city:"" %>" class="form-input"
                                            placeholder="e.g. Bangalore"></div>
                                    <button type="submit" class="btn btn-primary"
                                        style="width:100%; border-radius:12px; background:#e63946; border:none;">Apply
                                        Filters</button>
                                </form>
                            </div>
                            <h3
                                style="color:#1a1a1a; font-size:1.1rem; margin-bottom:20px; letter-spacing:1px; font-weight:800; border-bottom:3px solid #e63946; padding-bottom:8px; display:inline-block;">
                                QUICK ACCESS</h3>
                            <div style="display:flex; flex-direction:column; gap:8px;">
                                <a href="dashboard.jsp" class="sidebar-link">🏠 Dashboard</a>
                                <a href="profile.jsp" class="sidebar-link">👤 My Profile</a>
                                <a href="shortlist.jsp" class="sidebar-link">❤️ My Shortlist</a>
                                <a href="interests.jsp" class="sidebar-link">📩 Inbox <% if(navTotal> 0) { %>
                                        <span
                                            style="background:#e63946; color:white; padding:1px 7px; border-radius:10px; font-size:0.75rem;">
                                            <%= navTotal %>
                                        </span>
                                        <% } %></a>
                            </div>
                        </aside>

                        <main class="main-content">
                            <header style="margin-bottom: 3.5rem; text-align: center;">
                                <h2
                                    style="font-size: 4.5rem; font-weight: 400; color: #1a1a1a; margin: 0; font-family: 'Great Vibes', cursive; letter-spacing: 2px;">
                                    Discover Your Match</h2>
                                <div
                                    style="width: 80px; height: 4px; background: #e63946; margin: 10px auto; border-radius: 10px;">
                                </div>
                                <p style="color: #666; font-size: 1.2rem; margin-top: 5px;">Verified profiles tailored
                                    for
                                    you.</p>
                            </header>
                            <div
                                style="display:grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap:30px;">
                                <% if (results !=null && !results.isEmpty()) { for (Profile p : results) { String
                                    photoUrl=(p.getProfilePhoto() !=null && !p.getProfilePhoto().isEmpty()) ?
                                    request.getContextPath() + "/" + p.getProfilePhoto() : request.getContextPath() +
                                    ("/Male".equalsIgnoreCase(p.getGender()) ? "/images/groom1.jpg"
                                    : "/images/bride1.jpg" ); int age=0; if(p.getDob() !=null) { java.util.Calendar
                                    cal=java.util.Calendar.getInstance(); int curYear=cal.get(java.util.Calendar.YEAR);
                                    cal.setTime(p.getDob()); age=curYear - cal.get(java.util.Calendar.YEAR); } %>
                                    <div class="profile-card" style="position: relative;">
                                        <!-- Shortlist Icon -->
                                        <% String heartColor=shortlistedIds.contains(p.getUserId()) ? "#e63946"
                                            : "#cbd5e0" ; String heartIcon=shortlistedIds.contains(p.getUserId()) ? "❤️"
                                            : "🤍" ; %>
                                            <div style="position: absolute; top: 15px; right: 15px; z-index: 10;">
                                                <button onclick="toggleShortlist(<%= p.getUserId() %>, this)"
                                                    style="background: white; border: none; width: 40px; height: 40px; border-radius: 50%; display: flex; align-items: center; justify-content: center; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.1); font-size: 1.2rem; outline: none; transition: 0.3s; color: <%= heartColor %>;">
                                                    <%= heartIcon %>
                                                </button>
                                            </div>
                                            <div class="profile-img" style="background-image: url('<%= photoUrl %>');">
                                            </div>
                                            <div class="profile-info" style="padding: 20px;">
                                                <h4 style="font-size:1.3rem; margin:0; color:#1a1a1a;">
                                                    <%= p.getFullName() %>
                                                </h4>
                                                <p style="color:#666; margin:5px 0 15px;">
                                                    <%= age %> yrs • <%= p.getOccupation() %> • <%= p.getCity() %>
                                                </p>
                                                <a href="view-profile.jsp?id=<%= p.getUserId() %>"
                                                    class="btn btn-primary"
                                                    style="width:100%; border-radius:15px; background:#e63946; border:none; padding:12px;">View
                                                    Full Profile</a>
                                            </div>
                                    </div>
                                    <% } } else { %>
                                        <div
                                            style="grid-column:1/-1; text-align:center; padding:5rem; background:#fff; border-radius:40px; border:2px dashed #ffe4e6;">
                                            <span style="font-size:3rem;">💔</span>
                                            <h3 style="color:#666; margin-top:20px;">No matches found yet.</h3>
                                            <p style="color:#a0aec0;">Try loosening your filters to see more profiles.
                                            </p>
                                        </div>
                                        <% } %>
                            </div>
                        </main>
                    </div>

                    <script>
                        function toggleShortlist(targetId, btn) {
                            const isCurrentlyShortlisted = btn.innerText.includes("❤️");
                            const action = isCurrentlyShortlisted ? "remove" : "add";

                            const params = new URLSearchParams();
                            params.append("id", targetId);
                            params.append("action", action);

                            fetch("shortlist-action", {
                                method: "POST",
                                body: params,
                                headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
                            })
                                .then(response => response.text())
                                .then(data => {
                                    if (data.trim() === "SUCCESS") {
                                        btn.innerText = (action === "add" ? "❤️" : "🤍");
                                        btn.style.color = (action === "add" ? "#e63946" : "#cbd5e0");
                                    } else if (data.trim() === "LOGIN_REQUIRED") {
                                        window.location.href = "../login.jsp";
                                    } else {
                                        alert("Error: " + data);
                                    }
                                })
                                .catch(error => {
                                    console.error('Error:', error);
                                    alert("Failed to connect to server.");
                                });
                        }
                    </script>
                </body>

                </html>