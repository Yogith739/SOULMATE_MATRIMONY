<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page
        import="com.soulnest.model.User, com.soulnest.model.Profile, com.soulnest.dao.ProfileDAO, com.soulnest.dao.SubscriptionDAO, com.soulnest.model.Subscription, java.util.List"
        %>
        <% response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate" ); User user=(User)
            session.getAttribute("user"); if (user==null || !"USER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } ProfileDAO profileDAO=new ProfileDAO(); SubscriptionDAO
            subDAO=new SubscriptionDAO(); Profile profile=profileDAO.getProfileByUserId(user.getUserId()); if
            (profile==null) { profile=new Profile(); profile.setUserId(user.getUserId()); profile.setFullName("Member");
            } String mg=(profile.getGender() !=null) ? profile.getGender().trim() : "Not Specified" ; String tg="Female"
            .equalsIgnoreCase(mg) ? "Male" : "Female" ; List<Profile> recommendations = profileDAO.searchProfiles(tg,
            null, null, null, -1, -1, user.getUserId());
            boolean isFallback = false;
            if (recommendations == null || recommendations.isEmpty()) {
            recommendations = profileDAO.searchProfiles(null, null, null, null, -1, -1, user.getUserId());
            isFallback = true;
            }

            Subscription activeSub = null;
            try {
            activeSub = subDAO.getActiveSubscription(user.getUserId());
            } catch (Exception e) {}

            String pName = (activeSub != null) ? activeSub.getPlanName() : "Free Member";
            String pBtnText = (activeSub != null) ? "Renew Plan" : "Upgrade Now";
            String pBtnColor = (activeSub != null) ? "#e63946" : "#6c1a1a";

            String userFirstName = "MEMBER";
            if (profile.getFullName() != null && !profile.getFullName().isEmpty()) {
            userFirstName = profile.getFullName().split(" ")[0].toUpperCase();
            }

            String myPic;
            if (profile.getProfilePhoto() != null && !profile.getProfilePhoto().isEmpty()) {
            myPic = request.getContextPath() + "/" + profile.getProfilePhoto();
            } else {
            myPic = request.getContextPath() + ("/Male".equalsIgnoreCase(mg) ? "/images/groom1.jpg" :
            "/images/bride1.jpg");
            }

            int unreadCount = new com.soulnest.dao.MessageDAO().getUnreadCount(user.getUserId());
            int pendingCount = new com.soulnest.dao.InterestDAO().getReceivedInterests(user.getUserId()).size();
            int totalNotif = unreadCount + pendingCount;

            // Profile Completion Logic
            int completion = 0;
            if(profile.getFullName() != null && !profile.getFullName().isEmpty()) completion += 10;
            if(profile.getGender() != null && !profile.getGender().isEmpty()) completion += 10;
            if(profile.getDob() != null) completion += 10;
            if(profile.getReligion() != null && !profile.getReligion().isEmpty()) completion += 10;
            if(profile.getCity() != null && !profile.getCity().isEmpty()) completion += 10;
            if(profile.getOccupation() != null && !profile.getOccupation().isEmpty()) completion += 10;
            if(profile.getAboutMe() != null && !profile.getAboutMe().isEmpty()) completion += 10;
            if(profile.getProfilePhoto() != null && !profile.getProfilePhoto().isEmpty()) completion += 15;
            if(profile.getHeight() != null && !profile.getHeight().isEmpty()) completion += 5;
            if(profile.getWeight() != null && !profile.getWeight().isEmpty()) completion += 5;
            if(profile.getAnnualIncome() != null && !profile.getAnnualIncome().isEmpty()) completion += 5;
            %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>Dashboard - SoulNest</title>
                <link rel="stylesheet" href="../css/style.css?v=3.8">
                <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
                    rel="stylesheet">
                <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
            </head>

            <body class="dashboard-body">
                <div class="heart-rain" id="heartRain"></div>
                <nav>
                    <div class="logo">soul<span>nest</span></div>
                    <ul style="display:flex; list-style:none; gap:20px;">
                        <li><a href="../index.jsp">Home</a></li>
                        <li><a href="dashboard.jsp" class="active">Dashboard</a></li>
                        <li><a href="search.jsp">Find Partners</a></li>
                        <li><a href="interests.jsp">Messages & Interests
                                <% if(totalNotif> 0) { %>
                                    <span
                                        style="background:#e53e3e; color:white; padding:2px 8px; border-radius:10px; font-size:0.75rem; margin-left:5px; font-weight:800;">
                                        <%= totalNotif %>
                                    </span>
                                    <% } %>
                            </a></li>
                        <li><a href="plans.jsp">Membership</a></li>
                        <li><a href="shortlist.jsp">Shortlisted</a></li>
                    </ul>
                    <div style="display:flex; align-items:center; gap:15px;">
                        <img src="<%= myPic %>"
                            style="width:40px; height:40px; border-radius:50%; border:2px solid #fff; object-fit: cover;">
                        <span style="font-size:0.9rem;">Hi, <b>
                                <%= profile.getFullName() %>
                            </b></span>
                        <a href="../logout" class="btn btn-primary" style="padding:5px 15px;">Logout</a>
                    </div>
                </nav>

                <div style="display:flex; gap:30px; padding:30px; max-width:1300px; margin:0 auto;">
                    <aside
                        style="width:320px; flex-shrink:0; background: rgba(255, 255, 255, 0.9); border-radius:35px; padding:30px; box-shadow:0 20px 40px rgba(0,0,0,0.06); border:1px solid rgba(255,255,255,0.8); backdrop-filter:blur(15px); height:fit-content; position:sticky; top:110px;">
                        <h3
                            style="color:#1a1a1a; font-size:1.2rem; margin-bottom:25px; letter-spacing:1px; font-weight:800; border-bottom:3px solid #e63946; padding-bottom:10px; display:inline-block;">
                            QUICK ACCESS</h3>
                        <ul style="list-style:none; padding:0; display:flex; flex-direction:column; gap:10px;">
                            <li><a href="dashboard.jsp"
                                    style="text-decoration:none; color:white; background:#e63946; padding:15px 25px; border-radius:18px; display:block; font-weight:600; box-shadow:0 10px 20px rgba(230, 57, 70, 0.2);">🏠
                                    Dashboard</a></li>
                            <li><a href="profile.jsp"
                                    style="text-decoration:none; color:#4a5568; padding:12px 25px; border-radius:18px; display:block; font-weight:500; transition:0.3s;"
                                    onmouseover="this.style.background='rgba(230,57,70,0.05)'"
                                    onmouseout="this.style.background='transparent'">👤 Edit Profile</a></li>
                            <li><a href="photos.jsp"
                                    style="text-decoration:none; color:#4a5568; padding:12px 25px; border-radius:18px; display:block; font-weight:500; transition:0.3s;"
                                    onmouseover="this.style.background='rgba(230,57,70,0.05)'"
                                    onmouseout="this.style.background='transparent'">🖼️ My Photos</a></li>
                            <li><a href="shortlist.jsp"
                                    style="text-decoration:none; color:#4a5568; padding:12px 25px; border-radius:18px; display:block; font-weight:500; transition:0.3s;"
                                    onmouseover="this.style.background='rgba(230,57,70,0.05)'"
                                    onmouseout="this.style.background='transparent'">❤️ Shortlisted</a></li>
                            <li><a href="submit-story.jsp"
                                    style="text-decoration:none; color:#4a5568; padding:12px 25px; border-radius:18px; display:block; font-weight:500; transition:0.3s;"
                                    onmouseover="this.style.background='rgba(230,57,70,0.05)'"
                                    onmouseout="this.style.background='transparent'">✨ Share Story</a></li>
                            <li><a href="interests.jsp"
                                    style="text-decoration:none; color:#4a5568; padding:12px 25px; border-radius:18px; display:flex; align-items:center; justify-content:space-between; font-weight:500; transition:0.3s;"
                                    onmouseover="this.style.background='rgba(230,57,70,0.05)'"
                                    onmouseout="this.style.background='transparent'">
                                    <span>📩 Inbox</span>
                                    <% if(totalNotif> 0) { %>
                                        <span
                                            style="background:#e53e3e; color:white; padding:2px 10px; border-radius:12px; font-size:0.75rem; font-weight:800;">
                                            <%= totalNotif %>
                                        </span>
                                        <% } %>
                                </a></li>
                            <li><a href="search.jsp"
                                    style="text-decoration:none; color:#4a5568; padding:12px 25px; border-radius:18px; display:block; font-weight:500; transition:0.3s;"
                                    onmouseover="this.style.background='rgba(230,57,70,0.05)'"
                                    onmouseout="this.style.background='transparent'">🔍 Find Matches</a></li>
                        </ul>

                        <div
                            style="margin-top:30px; padding:25px; background:rgba(230,57,70,0.03); border-radius:25px; border:1px dashed rgba(230,57,70,0.2);">
                            <p
                                style="font-size:0.8rem; color:#718096; margin-bottom:10px; font-weight:700; text-transform: uppercase;">
                                Profile Strength: 85%</p>
                            <div style="height:8px; background:#edf2f7; border-radius:10px; overflow:hidden;">
                                <div
                                    style="width:85%; height:100%; background:linear-gradient(90deg, #e63946, #f87171);">
                                </div>
                            </div>
                        </div>
                    </aside>

                    <main style="flex-grow:1;">
                        <div style="margin-bottom:40px;">
                            <h1
                                style="font-size:4.5rem; margin:0; color:#1a1a1a; font-family: 'Great Vibes', cursive; font-weight: 400; letter-spacing: 2px;">
                                HELLO, <%= userFirstName %>!</h1>
                            <p style="color:#666; font-size:1.2rem; margin-top: -10px;">Welcome to your SoulNest portal.
                            </p>
                            <div
                                style="font-size:0.9rem; margin-top:10px; padding:8px 20px; background: white; display:inline-block; border-radius:20px; color:#1a1a1a; font-weight:500; box-shadow: 0 4px 15px rgba(0,0,0,0.05); border: 1px solid #f0f0f0;">
                                Matched for: <b style="color:#e63946;">
                                    <%= tg %>
                                </b> (Your Profile: <%= mg %>)
                            </div>
                        </div>

                        <div
                            style="background:#fff; padding:30px; border-radius:25px; border:1px solid #ffe4e6; display:flex; justify-content:space-between; align-items:center; margin-bottom:40px; box-shadow:0 10px 30px rgba(0,0,0,0.02); max-width:1300px;">
                            <div>
                                <p style="color:#e63946; font-weight:bold; margin:0;">Account Status</p>
                                <h2 style="margin:5px 0;">
                                    <%= pName %>
                                </h2>
                                <% if(activeSub !=null) { %>
                                    <p style="margin:0; color:#888;">Express Membership Active</p>
                                    <% } else { %>
                                        <p style="margin:0; color:#888;">Upgrade to connect with premium members.</p>
                                        <% } %>
                            </div>
                            <a href="plans.jsp" class="btn btn-primary"
                                style="background:<%= pBtnColor %>; padding:15px 30px; border-radius:15px; text-decoration:none; color:white; font-weight:700;">
                                <%= pBtnText %>
                            </a>
                        </div>

                        <section>
                            <div
                                style="display:flex; justify-content:space-between; align-items:center; margin-bottom:20px;">
                                <h3
                                    style="margin:0; text-transform:uppercase; font-weight:800; color:#1a1a1a; letter-spacing:1px;">
                                    <%= isFallback ? "RECENTLY JOINED" : "SUGGESTED " + tg + "S" %>
                                </h3>
                                <a href="search.jsp?gender=<%= tg %>"
                                    style="color:#e63946; text-decoration:none; font-weight:700; font-size:0.9rem;">VIEW
                                    ALL &rarr;</a>
                            </div>

                            <div
                                style="display:grid; grid-template-columns: repeat(auto-fill, minmax(260px, 1fr)); gap:25px;">
                                <% if (recommendations !=null && recommendations.size()> 0) {
                                    for (Profile p : recommendations) {
                                    String photoUrl = (p.getProfilePhoto() != null && !p.getProfilePhoto().isEmpty()) ?
                                    request.getContextPath() + "/" + p.getProfilePhoto() :
                                    request.getContextPath() + ("/Male".equalsIgnoreCase(p.getGender()) ?
                                    "/images/groom1.jpg" : "/images/bride1.jpg");

                                    int age = 0;
                                    if(p.getDob() != null) {
                                    java.util.Calendar cal = java.util.Calendar.getInstance();
                                    int curYear = cal.get(java.util.Calendar.YEAR);
                                    cal.setTime(p.getDob());
                                    age = curYear - cal.get(java.util.Calendar.YEAR);
                                    }
                                    %>
                                    <div style="background: white; border-radius: 25px; overflow: hidden; box-shadow: 0 10px 20px rgba(0,0,0,0.03); border: 1px solid #f0f0f0; transition: 0.3s;"
                                        onmouseover="this.style.transform='translateY(-10px)'; this.style.boxShadow='0 20px 40px rgba(0,0,0,0.1)';"
                                        onmouseout="this.style.transform='translateY(0)'; this.style.boxShadow='0 10px 20px rgba(0,0,0,0.03)';">
                                        <div style="height: 300px; background: url('<%= photoUrl %>') center/cover;">
                                        </div>
                                        <div style="padding: 20px;">
                                            <h4 style="margin: 0; font-size: 1.2rem; color: #1a1a1a;">
                                                <%= p.getFullName() %>
                                            </h4>
                                            <p style="color: #666; font-size: 0.9rem; margin: 5px 0 15px;">
                                                <%= age %> yrs • <%= p.getOccupation() %> • <%= p.getCity() %>
                                            </p>
                                        </div>
                                        <a href="view-profile.jsp?id=<%= p.getUserId() %>"
                                            style="display: block; text-align: center; background: #e63946; color: white; padding: 12px; border-radius: 12px; text-decoration: none; font-weight: 600; transition: 0.3s;">View
                                            Profile</a>
                                    </div>
                                    <% } } %>
                            </div>
                        </section>
                    </main>
                </div>
            </body>
            <script>
                document.addEventListener('DOMContentLoaded', () => {
                    const rain = document.getElementById('heartRain');
                    for (let i = 0; i < 20; i++) {
                        const heart = document.createElement('div');
                        heart.className = 'heart';
                        heart.style.left = Math.random() * 100 + 'vw';
                        heart.style.animationDelay = Math.random() * 10 + 's';
                        rain.appendChild(heart);
                    }
                });
            </script>

            </html>