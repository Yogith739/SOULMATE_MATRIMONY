<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.*" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"USER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp" ); return; } ProfileDAO profileDAO=new
            ProfileDAO(); Profile profile=profileDAO.getProfileByUserId(user.getUserId()); String
            msg=request.getParameter("msg"); String error=(String) request.getAttribute("error"); MessageDAO mDAO=new
            MessageDAO(); InterestDAO iDAO=new InterestDAO(); int navUnread=mDAO.getUnreadCount(user.getUserId()); int
            navPending=iDAO.getReceivedInterests(user.getUserId()).size(); int totalNotif=navUnread + navPending; %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>Manage Profile - SoulNest</title>
                <link rel="stylesheet" href="../css/style.css">
                <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
                    rel="stylesheet">
                <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
                <style>
                    .dashboard-grid {
                        display: grid;
                        grid-template-columns: 320px 1fr;
                        gap: 30px;
                        max-width: 1400px;
                        margin: 0 auto;
                        padding: 40px 20px;
                        align-items: start;
                    }

                    .sidebar-premium {
                        background: rgba(255, 255, 255, 0.9);
                        border-radius: 30px;
                        padding: 30px;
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
                        border-radius: 15px;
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
                        font-weight: 600;
                        box-shadow: 0 10px 20px rgba(230, 57, 70, 0.2);
                    }

                    .profile-form-container {
                        background: white;
                        padding: 3rem;
                        border-radius: 40px;
                        box-shadow: 0 15px 50px rgba(0, 0, 0, 0.03);
                        border: 1px solid #f0f0f0;
                    }

                    .form-section {
                        margin-bottom: 3.5rem;
                    }

                    .form-section h3 {
                        font-size: 1.4rem;
                        font-weight: 800;
                        color: #1a1a1a;
                        margin-bottom: 2rem;
                        padding-bottom: 0.7rem;
                        border-bottom: 3px solid #ffebeb;
                        display: inline-block;
                    }

                    .form-grid {
                        display: grid;
                        grid-template-columns: 1fr 1fr;
                        gap: 2rem;
                    }

                    .form-group label {
                        display: block;
                        margin-bottom: 0.8rem;
                        font-weight: 600;
                        color: #444;
                        font-size: 0.95rem;
                    }

                    .form-group input,
                    .form-group select,
                    .form-group textarea {
                        width: 100%;
                        padding: 1.1rem 1.4rem;
                        border: 2px solid #f5f5f5;
                        border-radius: 15px;
                        background: #fafafa;
                        font-family: inherit;
                        font-size: 1rem;
                        transition: all 0.3s;
                    }

                    .form-group input:focus {
                        border-color: #e63946;
                        background: white;
                        box-shadow: 0 0 0 5px rgba(230, 57, 70, 0.1);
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
                        <li><a href="interests.jsp">Inbox <% if(totalNotif> 0) { %><span
                                        style="background:#e53e3e; color:white; padding:2px 8px; border-radius:10px; font-size:0.75rem;">
                                        <%= totalNotif %>
                                    </span>
                                    <% } %></a></li>
                    </ul>
                    <div class="auth-buttons"><a href="../logout" class="btn btn-primary"
                            style="background:#e63946; border:none; padding:8px 20px; border-radius:12px;">Logout</a>
                    </div>
                </nav>

                <div class="dashboard-grid">
                    <aside class="sidebar-premium">
                        <h3
                            style="color:#1a1a1a; font-size:1.1rem; margin-bottom:20px; letter-spacing:1px; font-weight:800; border-bottom:3px solid #e63946; padding-bottom:8px; display:inline-block;">
                            QUICK ACCESS</h3>
                        <div style="display:flex; flex-direction:column; gap:8px;">
                            <a href="dashboard.jsp" class="sidebar-link">🏠 Dashboard</a>
                            <a href="profile.jsp" class="sidebar-link active">👤 Manage Profile</a>
                            <a href="photos.jsp" class="sidebar-link">🖼️ Photo Gallery</a>
                            <a href="interests.jsp" class="sidebar-link"><span>📩 Inbox</span>
                                <% if(totalNotif> 0) { %>
                                    <span
                                        style="background:#e63946; color:white; padding:1px 7px; border-radius:10px; font-size:0.75rem;">
                                        <%= totalNotif %>
                                    </span>
                                    <% } %>
                            </a>
                            <a href="search.jsp" class="sidebar-link">🔍 Find Matches</a>
                            <a href="plans.jsp" class="sidebar-link">💎 Get Premium</a>
                        </div>
                        <div
                            style="margin-top:25px; padding:25px; background:rgba(230,57,70,0.03); border-radius:25px; border:1px dashed rgba(230,57,70,0.1);">
                            <p
                                style="font-size:0.75rem; color:#718096; margin-bottom:10px; font-weight:700; text-transform:uppercase;">
                                Profile Strength</p>
                            <div style="height:8px; background:#edf2f7; border-radius:10px; overflow:hidden;">
                                <div
                                    style="width:85%; height:100%; background:linear-gradient(90deg, #e63946, #f87171);">
                                </div>
                            </div>
                        </div>
                    </aside>

                    <main class="main-content">
                        <header style="margin-bottom: 3.5rem;">
                            <h2
                                style="font-size: 4rem; font-weight: 400; color: #1a1a1a; margin: 0; font-family: 'Great Vibes', cursive; letter-spacing: 2px;">
                                Complete Your Profile</h2>
                            <p style="color: #666; font-size: 1.1rem; margin-top: -5px;">Provide details to find your
                                perfect match.</p>
                        </header>

                        <% if ("complete".equals(msg)) { %>
                            <div
                                style="background:#fff5f5; color:#e53e3e; padding:1.2rem; border-radius:12px; margin-bottom:2rem; border-left:5px solid #e53e3e; font-weight:500;">
                                🛡️ Please complete your profile to explore matches.</div>
                            <% } %>
                                <% if (error !=null) { %>
                                    <div
                                        style="background:#fff5f5; color:#e53e3e; padding:1.2rem; border-radius:12px; margin-bottom:2rem; border:1px solid #feb2b2;">
                                        ⚠️ <%= error %>
                                    </div>
                                    <% } %>

                                        <form action="update-profile-action.jsp" method="post"
                                            class="profile-form-container">
                                            <div class="form-section">
                                                <h3>Basic Information</h3>
                                                <div class="form-grid">
                                                    <div class="form-group"><label>Full Name</label><input type="text"
                                                            name="fullName"
                                                            value="<%= (profile != null && profile.getFullName() != null) ? profile.getFullName() : "" %>"
                                                            required></div>
                                                    <div class="form-group"><label>Phone Number</label><input type="tel"
                                                            name="phoneNumber"
                                                            value="<%= (profile != null && profile.getPhoneNumber() != null) ? profile.getPhoneNumber() : "" %>">
                                                    </div>
                                                    <div class="form-group"><label>Gender</label><select name="gender"
                                                            required>
                                                            <option value="">Select Gender</option>
                                                            <option value="Male" <%=(profile !=null && "Male"
                                                                .equalsIgnoreCase(profile.getGender())) ? "selected"
                                                                : "" %>>Male</option>
                                                            <option value="Female" <%=(profile !=null && "Female"
                                                                .equalsIgnoreCase(profile.getGender())) ? "selected"
                                                                : "" %>>Female</option>
                                                        </select></div>
                                                    <div class="form-group"><label>Date of Birth</label><input
                                                            type="date" name="dob"
                                                            value="<%= (profile != null && profile.getDob() != null) ? profile.getDob() : "" %>"
                                                            required></div>
                                                    <div class="form-group"><label>Mother Tongue</label><input
                                                            type="text" name="motherTongue"
                                                            value="<%= (profile != null && profile.getMotherTongue() != null) ? profile.getMotherTongue() : "" %>"
                                                            required></div>
                                                </div>
                                            </div>
                                            <div class="form-section">
                                                <h3>Religion & Location</h3>
                                                <div class="form-grid">
                                                    <div class="form-group"><label>Religion</label><input type="text"
                                                            name="religion"
                                                            value="<%= (profile != null && profile.getReligion() != null) ? profile.getReligion() : "" %>"
                                                            required></div>
                                                    <div class="form-group"><label>Caste</label><input type="text"
                                                            name="caste"
                                                            value="<%= (profile != null && profile.getCaste() != null) ? profile.getCaste() : "" %>">
                                                    </div>
                                                    <div class="form-group"><label>City</label><input type="text"
                                                            name="city"
                                                            value="<%= (profile != null && profile.getCity() != null) ? profile.getCity() : "" %>"
                                                            required></div>
                                                    <div class="form-group"><label>State</label><input type="text"
                                                            name="state"
                                                            value="<%= (profile != null && profile.getState() != null) ? profile.getState() : "" %>"
                                                            required></div>
                                                </div>
                                            </div>
                                            <div class="form-section">
                                                <h3>Horoscopic & Personal Details</h3>
                                                <div class="form-grid">
                                                    <div class="form-group"><label>Rashi</label>
                                                        <input type="text" name="rashi"
                                                            value="<%= (profile != null && profile.getRashi() != null) ? profile.getRashi() : "" %>"
                                                            placeholder="e.g. Simha, Karka">
                                                    </div>
                                                    <div class="form-group"><label>Nakshathra</label>
                                                        <input type="text" name="nakshathra"
                                                            value="<%= (profile != null && profile.getNakshathra() != null) ? profile.getNakshathra() : "" %>"
                                                            placeholder="e.g. Ashwini, Bharani">
                                                    </div>
                                                    <div class="form-group"><label>Blood Group</label>
                                                        <select name="bloodGroup">
                                                            <option value="">Select Blood Group</option>
                                                            <% String[] bgList={"A+", "A-" , "B+" , "B-" , "O+" , "O-"
                                                                , "AB+" , "AB-" }; for(String bg : bgList) { %>
                                                                <option value="<%= bg %>" <%=(profile !=null &&
                                                                    bg.equals(profile.getBloodGroup())) ? "selected"
                                                                    : "" %>><%= bg %>
                                                                </option>
                                                                <% } %>
                                                        </select>
                                                    </div>
                                                    <div class="form-group"><label>Hobbies</label>
                                                        <input type="text" name="hobbies"
                                                            value="<%= (profile != null && profile.getHobbies() != null) ? profile.getHobbies() : "" %>"
                                                            placeholder="e.g. Reading, Traveling">
                                                    </div>
                                                    <div class="form-group"><label>Lifestyle</label>
                                                        <input type="text" name="lifestyle"
                                                            value="<%= (profile != null && profile.getLifestyle() != null) ? profile.getLifestyle() : "" %>"
                                                            placeholder="e.g. Vegetarian, Non-Smoker">
                                                    </div>
                                                    <div class="form-group" style="grid-column: span 2;"><label>Family
                                                            Details</label>
                                                        <textarea name="familyDetails" rows="3"
                                                            placeholder="Tell us about your family background..."><%= (profile != null && profile.getFamilyDetails() != null) ? profile.getFamilyDetails() : "" %></textarea>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="form-section">
                                                <h3>Personal & Professional</h3>
                                                <div class="form-grid">
                                                    <div class="form-group"><label>Education</label><input type="text"
                                                            name="education"
                                                            value="<%= (profile != null && profile.getEducation() != null) ? profile.getEducation() : "" %>"
                                                            required></div>
                                                    <div class="form-group"><label>Occupation</label><input type="text"
                                                            name="occupation"
                                                            value="<%= (profile != null && profile.getOccupation() != null) ? profile.getOccupation() : "" %>"
                                                            required></div>
                                                    <div class="form-group"><label>Height</label><input type="text"
                                                            name="height"
                                                            value="<%= (profile != null && profile.getHeight() != null) ? profile.getHeight() : "" %>">
                                                    </div>
                                                    <div class="form-group"><label>Weight</label><input type="text"
                                                            name="weight"
                                                            value="<%= (profile != null && profile.getWeight() != null) ? profile.getWeight() : "" %>">
                                                    </div>
                                                    <div class="form-group"><label>Annual Income</label><input
                                                            type="text" name="annualIncome"
                                                            value="<%= (profile != null && profile.getAnnualIncome() != null) ? profile.getAnnualIncome() : "" %>">
                                                    </div>
                                                    <div class="form-group" style="grid-column: span 2;"><label>About
                                                            Me</label><textarea name="aboutMe"
                                                            rows="4"><%= (profile != null && profile.getAboutMe() != null) ? profile.getAboutMe() : "" %></textarea>
                                                    </div>
                                                </div>
                                            </div>
                                            <div style="margin-top: 2rem; display: flex; gap: 1rem;">
                                                <button type="submit" class="btn btn-primary"
                                                    style="padding:1rem 4rem; border-radius:15px; font-weight:700; background:#e63946; border:none; color:white; cursor:pointer;">Save
                                                    Profile</button>
                                                <a href="dashboard.jsp" class="btn"
                                                    style="padding:1rem 2rem; border-radius:15px; background:#f0f0f0; color:#555; text-decoration:none; display:flex; align-items:center; font-weight:600;">Cancel</a>
                                            </div>
                                        </form>
                    </main>
                </div>
            </body>

            </html>