<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.User, com.soulnest.model.Profile, com.soulnest.dao.ProfileDAO" %>

        <% User user=(User) session.getAttribute("user"); if (user==null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } String profileIdParam=request.getParameter("id"); if
            (profileIdParam==null || profileIdParam.isEmpty()) { response.sendRedirect("users.jsp"); return; } int
            targetUserId=0; try { targetUserId=Integer.parseInt(profileIdParam); } catch (NumberFormatException e) {
            response.sendRedirect("users.jsp"); return; } ProfileDAO profileDAO=new ProfileDAO(); Profile
            targetProfile=profileDAO.getProfileByUserId(targetUserId); if (targetProfile==null) { %>
            <div style="text-align:center; padding:50px;">
                <h2>User Profile Not Found</h2>
                <p>The profile you are looking for might have been removed or deactivated.</p>
                <a href="users.jsp">Go back to User Management</a>
            </div>
            <% return; } String photoUrl; if (targetProfile.getProfilePhoto() !=null &&
                !targetProfile.getProfilePhoto().isEmpty()) { photoUrl=request.getContextPath() + "/" +
                targetProfile.getProfilePhoto(); } else if ("Male".equalsIgnoreCase(targetProfile.getGender())) {
                photoUrl="https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg" ; } else {
                photoUrl="https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg" ; } %>

                <!DOCTYPE html>
                <html>

                <head>
                    <title>View Profile - SoulNest Admin</title>
                    <link rel="stylesheet" href="../css/style.css">
                    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
                        rel="stylesheet">
                    <style>
                        .profile-view-container {
                            display: grid;
                            grid-template-columns: 350px 1fr;
                            gap: 2.5rem;
                            margin-top: 2rem;
                        }

                        .profile-side-card {
                            background: white;
                            padding: 2rem;
                            border-radius: 30px;
                            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.03);
                            text-align: center;
                            height: fit-content;
                        }

                        .view-profile-img {
                            width: 100%;
                            height: 350px;
                            border-radius: 20px;
                            background-size: cover;
                            background-position: center;
                            margin-bottom: 1.5rem;
                            border: 5px solid #fff;
                            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                        }

                        .info-section {
                            background: white;
                            padding: 2.5rem;
                            border-radius: 30px;
                            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.03);
                            margin-bottom: 2rem;
                        }

                        .info-section h3 {
                            font-size: 1.5rem;
                            margin-bottom: 1.5rem;
                            color: #1a1a1a;
                            border-bottom: 3px solid #ffebeb;
                            padding-bottom: 0.5rem;
                            display: inline-block;
                        }

                        .info-grid {
                            display: grid;
                            grid-template-columns: repeat(2, 1fr);
                            gap: 1.5rem;
                        }

                        .info-item label {
                            display: block;
                            color: #888;
                            font-size: 0.85rem;
                            margin-bottom: 0.3rem;
                            text-transform: uppercase;
                            letter-spacing: 1px;
                            font-weight: 600;
                        }

                        .info-item p {
                            font-weight: 600;
                            color: #333;
                            font-size: 1.05rem;
                        }

                        .admin-action-btn {
                            background: #e53e3e;
                            color: white;
                            padding: 0.8rem 1.5rem;
                            border-radius: 10px;
                            text-decoration: none;
                            display: inline-block;
                            font-weight: 600;
                            margin-top: 1rem;
                            cursor: pointer;
                            border: none;
                        }
                    </style>
                </head>

                <body class="dashboard-body">
                    <nav>
                        <div class="logo">SoulNest (Admin)</div>
                        <div class="auth-buttons">
                            <span style="margin-right: 15px;">Admin Control Panel</span>
                            <a href="../logout" class="btn btn-secondary">Logout</a>
                        </div>
                    </nav>

                    <div class="dashboard-grid">
                        <div class="sidebar">
                            <ul>
                                <li><a href="../index.jsp">🏠 Website Home</a></li>
                                <li><a href="dashboard.jsp">Stats Overview</a></li>
                                <li><a href="approve-profiles.jsp">Pending Approvals</a></li>
                                <li><a href="photo-approval.jsp">Photo Moderation</a></li>
                                <li><a href="users.jsp" class="active">Manage Users</a></li>
                                <li><a href="reports.jsp">Reports</a></li>
                            </ul>
                        </div>

                        <main class="main-content">
                            <a href="users.jsp"
                                style="color: #666; text-decoration: none; margin-bottom: 2rem; display: flex; align-items: center; gap: 0.5rem; font-weight: 600;">
                                <span style="font-size: 1.2rem;">←</span> Back to User Management
                            </a>

                            <div class="profile-view-container">
                                <div class="profile-side-card">
                                    <div class="view-profile-img" style="background-image: url('<%= photoUrl %>');">
                                    </div>
                                    <h2 style="margin-bottom: 0.5rem; font-weight: 800;">
                                        <%= targetProfile.getFullName() %>
                                    </h2>
                                    <p style="color: #666; font-weight: 500;">
                                        <%= targetProfile.getOccupation() %>
                                    </p>
                                    <p style="color: #888; font-size: 0.9rem;">
                                        <%= targetProfile.getCity() %>, <%= targetProfile.getState() %>
                                    </p>

                                    <div style="margin-top: 2rem; padding-top: 1rem; border-top: 1px solid #eee;">
                                        <p style="font-size: 0.8rem; color: #888; margin-bottom: 1rem;">Admin Actions
                                        </p>
                                        <button class="admin-action-btn"
                                            onclick="alert('Block functionality coming soon')">Block User 🚫</button>
                                    </div>
                                </div>

                                <div class="profile-details">
                                    <section class="info-section">
                                        <h3>About User</h3>
                                        <p style="line-height: 1.8; color: #555; font-size: 1.1rem;">
                                            <%= (targetProfile.getAboutMe() !=null &&
                                                !targetProfile.getAboutMe().isEmpty()) ? targetProfile.getAboutMe()
                                                : "No bio provided." %>
                                        </p>
                                    </section>

                                    <section class="info-section">
                                        <h3>Basic Details</h3>
                                        <div class="info-grid">
                                            <div class="info-item">
                                                <label>Gender</label>
                                                <p>
                                                    <%= targetProfile.getGender() %>
                                                </p>
                                            </div>
                                            <div class="info-item">
                                                <label>Date of Birth</label>
                                                <p>
                                                    <%= targetProfile.getDob() !=null ? targetProfile.getDob()
                                                        : "Not specified" %>
                                                </p>
                                            </div>
                                            <div class="info-item">
                                                <label>Religion</label>
                                                <p>
                                                    <%= targetProfile.getReligion() %>
                                                </p>
                                            </div>
                                            <div class="info-item">
                                                <label>Caste</label>
                                                <p>
                                                    <%= (targetProfile.getCaste() !=null &&
                                                        !targetProfile.getCaste().isEmpty()) ? targetProfile.getCaste()
                                                        : "N/A" %>
                                                </p>
                                            </div>
                                            <div class="info-item">
                                                <label>Mother Tongue</label>
                                                <p>
                                                    <%= (targetProfile.getMotherTongue() !=null &&
                                                        !targetProfile.getMotherTongue().isEmpty()) ?
                                                        targetProfile.getMotherTongue() : "Not specified" %>
                                                </p>
                                            </div>
                                            <div class="info-item">
                                                <label>Profile Created By</label>
                                                <p>
                                                    <%= targetProfile.getProfileCreatedBy() %>
                                                </p>
                                            </div>
                                        </div>
                                    </section>

                                    <section class="info-section" style="margin-bottom: 0;">
                                        <h3>Professional Details</h3>
                                        <div class="info-grid">
                                            <div class="info-item">
                                                <label>Education</label>
                                                <p>
                                                    <%= targetProfile.getEducation() %>
                                                </p>
                                            </div>
                                            <div class="info-item">
                                                <label>Occupation</label>
                                                <p>
                                                    <%= targetProfile.getOccupation() %>
                                                </p>
                                            </div>
                                            <div class="info-item">
                                                <label>City</label>
                                                <p>
                                                    <%= targetProfile.getCity() %>
                                                </p>
                                            </div>
                                            <div class="info-item">
                                                <label>State</label>
                                                <p>
                                                    <%= targetProfile.getState() %>
                                                </p>
                                            </div>
                                        </div>
                                    </section>
                                </div>
                            </div>
                        </main>
                    </div>
                </body>

                </html>