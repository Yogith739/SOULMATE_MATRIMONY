<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.*" %>
        <% User u=(User)session.getAttribute("user"); if(u==null || !"USER".equalsIgnoreCase(u.getRole())) {
            response.sendRedirect("../login.jsp"); return; } String idStr=request.getParameter("id"); if(idStr==null ||
            idStr.isEmpty()) { response.sendRedirect("dashboard.jsp"); return; } int tId=Integer.parseInt(idStr);
            ProfileDAO pd=new ProfileDAO(); Profile p=pd.getProfileByUserId(tId); if(p==null) { String
            errMsg="Profile Not Found" ; out.print(errMsg); return; } String photo=p.getProfilePhoto(); String
            ctx=request.getContextPath(); if(photo !=null && !photo.isEmpty()) { photo=ctx + "/" + photo; } else {
            String gen=p.getGender(); String path="/Male" .equalsIgnoreCase(gen) ? "/images/groom1.jpg"
            : "/images/bride1.jpg" ; photo=ctx + path; } String ab=p.getAboutMe(); if(ab==null || ab.isEmpty()) {
            ab="Looking for a soulmate." ; } String rs=(p.getRashi() !=null && !p.getRashi().isEmpty()) ? p.getRashi()
            : "N/A" ; String nk=(p.getNakshathra() !=null && !p.getNakshathra().isEmpty()) ? p.getNakshathra() : "N/A" ;
            String bg=(p.getBloodGroup() !=null && !p.getBloodGroup().isEmpty()) ? p.getBloodGroup() : "N/A" ; String
            hb=(p.getHobbies() !=null && !p.getHobbies().isEmpty()) ? p.getHobbies() : "N/A" ; InterestDAO iDAO=new
            InterestDAO(); String iStatus=iDAO.getInterestStatus(u.getUserId(), p.getUserId()); MessageDAO mDAO=new
            MessageDAO(); int navTotal=mDAO.getUnreadCount(u.getUserId()) +
            iDAO.getReceivedInterests(u.getUserId()).size(); %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>
                    <%= p.getFullName() %> - SoulNest
                </title>
                <link rel="stylesheet" href="../css/style.css?v=8.0">
                <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
                    rel="stylesheet">
                <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
                <style>
                    .dashboard-grid {
                        display: grid;
                        grid-template-columns: 320px 1fr;
                        gap: 40px;
                        max-width: 1400px;
                        margin: 0 auto;
                        padding: 40px 20px;
                        align-items: start;
                    }

                    .sidebar-premium {
                        background: rgba(255, 255, 255, 0.9);
                        border-radius: 35px;
                        padding: 30px;
                        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.06);
                        border: 1px solid rgba(255, 255, 255, 0.8);
                        backdrop-filter: blur(15px);
                        position: sticky;
                        top: 100px;
                    }

                    .sidebar-link {
                        text-decoration: none;
                        color: #4a5568;
                        padding: 12px 25px;
                        border-radius: 18px;
                        display: flex;
                        align-items: center;
                        justify-content: space-between;
                        font-weight: 500;
                        transition: 0.3s;
                        margin-bottom: 8px;
                    }

                    .sidebar-link:hover {
                        background: rgba(230, 57, 70, 0.05);
                        color: #e63946;
                    }

                    .profile-container {
                        display: grid;
                        grid-template-columns: 400px 1fr;
                        gap: 30px;
                    }

                    .profile-card-sticky {
                        background: white;
                        padding: 30px;
                        border-radius: 35px;
                        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.05);
                        text-align: center;
                        border: 1px solid #f0f0f0;
                        position: sticky;
                        top: 100px;
                    }

                    .profile-image {
                        width: 100%;
                        height: 450px;
                        border-radius: 25px;
                        object-fit: cover;
                        margin-bottom: 20px;
                        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
                    }

                    .info-box {
                        background: white;
                        padding: 35px;
                        border-radius: 35px;
                        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.02);
                        border: 1px solid #f0f0f0;
                        margin-bottom: 30px;
                    }

                    .info-box h3 {
                        font-size: 1.4rem;
                        font-weight: 800;
                        color: #1a1a1a;
                        margin-bottom: 25px;
                        display: flex;
                        align-items: center;
                        gap: 15px;
                    }

                    .info-box h3::before {
                        content: '❤';
                        color: #e63946;
                    }

                    .data-grid {
                        display: grid;
                        grid-template-columns: 1fr 1fr;
                        gap: 25px;
                    }

                    .data-item label {
                        display: block;
                        font-size: 0.85rem;
                        color: #888;
                        font-weight: 600;
                        text-transform: uppercase;
                        margin-bottom: 5px;
                    }

                    .data-item p {
                        font-size: 1.1rem;
                        font-weight: 700;
                        color: #333;
                        margin: 0;
                    }

                    .btn-connect {
                        width: 100%;
                        padding: 15px;
                        border-radius: 18px;
                        font-weight: 800;
                        border: none;
                        cursor: pointer;
                        transition: 0.3s;
                        text-decoration: none;
                        display: block;
                        margin-top: 15px;
                        text-align: center;
                    }

                    .back-btn {
                        display: inline-flex;
                        align-items: center;
                        gap: 10px;
                        text-decoration: none;
                        color: #666;
                        font-weight: 600;
                        margin-bottom: 20px;
                        transition: 0.3s;
                    }

                    .back-btn:hover {
                        color: #e63946;
                        transform: translateX(-5px);
                    }
                </style>
            </head>

            <body class="dashboard-body">
                <nav>
                    <div class="logo">soul<span>nest</span></div>
                    <ul style="display:flex; list-style:none; gap:20px;">
                        <li><a href="../index.jsp">Home</a></li>
                        <li><a href="dashboard.jsp">Dashboard</a></li>
                        <li><a href="search.jsp">Find Partners</a></li>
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
                        <h3
                            style="color:#1a1a1a; font-size:1.1rem; margin-bottom:20px; letter-spacing:1px; font-weight:800; border-bottom:3px solid #e63946; padding-bottom:8px; display:inline-block;">
                            QUICK ACCESS</h3>
                        <div style="display:flex; flex-direction:column; gap:5px;">
                            <a href="dashboard.jsp" class="sidebar-link">🏠 Dashboard</a>
                            <a href="profile.jsp" class="sidebar-link">👤 Profile Settings</a>
                            <a href="photos.jsp" class="sidebar-link">🖼️ My Gallery</a>
                            <a href="interests.jsp" class="sidebar-link"><span>📩 Inbox</span>
                                <% if(navTotal> 0) { %>
                                    <span
                                        style="background:#e63946; color:white; padding:2px 10px; border-radius:12px; font-size:0.75rem; font-weight:800;">
                                        <%= navTotal %>
                                    </span>
                                    <% } %>
                            </a>
                            <a href="search.jsp" class="sidebar-link">🔍 Find Matches</a>
                        </div>
                    </aside>

                    <main class="main-content">
                        <a href="javascript:history.back()" class="back-btn">← Back to Results</a>

                        <div class="profile-container">
                            <div class="profile-card-sticky">
                                <img src="<%= photo %>" alt="<%= p.getFullName() %>" class="profile-image">
                                <h2
                                    style="font-size: 2.22rem; margin: 0; font-family: 'Great Vibes', cursive; color: #1a1a1a;">
                                    <%= p.getFullName() %>
                                </h2>
                                <p style="color: #666; margin-top: 5px; font-weight: 500;">
                                    <%= p.getOccupation() %> • <%= p.getCity() %>
                                </p>

                                <div style="margin-top: 25px; background: #fff5f5; padding: 20px; border-radius: 25px;">
                                    <% if ("CONNECTED".equals(iStatus)) { %>
                                        <div
                                            style="background: #c6f6d5; color: #22543d; padding: 12px; border-radius: 12px; font-weight: 800; margin-bottom: 10px;">
                                            ✓ CONNECTED</div>
                                        <a href="chat.jsp?id=<%= p.getUserId() %>" class="btn-connect"
                                            style="background: #e63946; color: white;">START CHAT 💬</a>
                                        <% } else if ("SENT".equals(iStatus)) { %>
                                            <div
                                                style="background: #e9d8fd; color: #553c9a; padding: 12px; border-radius: 12px; font-weight: 800;">
                                                ✓ INTEREST SENT</div>
                                            <p style="font-size: 0.8rem; color: #666; margin-top: 8px;">Waiting for
                                                their response...</p>
                                            <% } else if ("RECEIVED".equals(iStatus)) { %>
                                                <div
                                                    style="background: #fed7e2; color: #9b2c2c; padding: 12px; border-radius: 12px; font-weight: 800; margin-bottom: 10px;">
                                                    THEY SENT AN INTEREST!</div>
                                                <form action="<%=ctx%>/send-interest" method="post">
                                                    <input type="hidden" name="receiverId" value="<%= p.getUserId() %>">
                                                    <button type="submit" class="btn-connect"
                                                        style="background: #48bb78; color: white;">ACCEPT & CONNECT
                                                        ❤</button>
                                                </form>
                                                <% } else { %>
                                                    <p
                                                        style="font-size: 0.95rem; margin-bottom: 15px; color: #1a1a1a; font-weight: 600;">
                                                        Match with <%= p.getFullName() %>?</p>
                                                    <form action="<%=ctx%>/send-interest" method="post">
                                                        <input type="hidden" name="receiverId"
                                                            value="<%= p.getUserId() %>">
                                                        <button type="submit" class="btn-connect"
                                                            style="background: #e63946; color: white;">SEND INTEREST
                                                            💌</button>
                                                    </form>
                                                    <% } %>
                                </div>
                            </div>

                            <div class="profile-details-scroll">
                                <div class="info-box">
                                    <h3>About Me</h3>
                                    <p style="line-height: 1.8; color: #555; font-size: 1.1rem; margin: 0;">
                                        <%= ab %>
                                    </p>
                                </div>

                                <div class="info-box">
                                    <h3>Basic Information</h3>
                                    <div class="data-grid">
                                        <div class="data-item"><label>Gender</label>
                                            <p>
                                                <%= p.getGender() %>
                                            </p>
                                        </div>
                                        <div class="data-item"><label>Date of Birth</label>
                                            <p>
                                                <%= p.getDob() %>
                                            </p>
                                        </div>
                                        <div class="data-item"><label>Mother Tongue</label>
                                            <p>
                                                <%= p.getMotherTongue() %>
                                            </p>
                                        </div>
                                        <div class="data-item"><label>Religion</label>
                                            <p>
                                                <%= p.getReligion() %>
                                            </p>
                                        </div>
                                        <div class="data-item"><label>Caste</label>
                                            <p>
                                                <%= p.getCaste() %>
                                            </p>
                                        </div>
                                        <div class="data-item"><label>Blood Group</label>
                                            <p>
                                                <%= bg %>
                                            </p>
                                        </div>
                                    </div>
                                </div>

                                <div class="info-box">
                                    <h3>Education & Profession</h3>
                                    <div class="data-grid">
                                        <div class="data-item"><label>Education</label>
                                            <p>
                                                <%= p.getEducation() %>
                                            </p>
                                        </div>
                                        <div class="data-item"><label>Occupation</label>
                                            <p>
                                                <%= p.getOccupation() %>
                                            </p>
                                        </div>
                                    </div>
                                </div>

                                <div class="info-box">
                                    <h3>Horoscope & Personal</h3>
                                    <div class="data-grid">
                                        <div class="data-item"><label>Rashi</label>
                                            <p>
                                                <%= rs %>
                                            </p>
                                        </div>
                                        <div class="data-item"><label>Nakshathra</label>
                                            <p>
                                                <%= nk %>
                                            </p>
                                        </div>
                                        <div class="data-item"><label>Hobbies</label>
                                            <p>
                                                <%= hb %>
                                            </p>
                                        </div>
                                    </div>
                                </div>

                                <div class="info-box">
                                    <h3>Location Details</h3>
                                    <div class="data-grid">
                                        <div class="data-item"><label>City</label>
                                            <p>
                                                <%= p.getCity() %>
                                            </p>
                                        </div>
                                        <div class="data-item"><label>State</label>
                                            <p>
                                                <%= p.getState() %>
                                            </p>
                                        </div>
                                        <div class="data-item"><label>Country</label>
                                            <p>
                                                <%= p.getCountry() %>
                                            </p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </body>

            </html>