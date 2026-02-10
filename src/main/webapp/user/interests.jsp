<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.*" %>
        <% User user=(User) session.getAttribute("user"); if(user==null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp" ); return; } InterestDAO interestDAO=new
            InterestDAO(); MessageDAO messageDAO=new MessageDAO(); List<Map<String, Object>> pending =
            interestDAO.getReceivedInterests(user.getUserId());
            List<Map<String, Object>> connected = interestDAO.getConnections(user.getUserId());
                int unreadTotalCount = messageDAO.getUnreadCount(user.getUserId());
                int totalNotif = pending.size() + unreadTotalCount;
                String msg = request.getParameter("msg");
                String err = request.getParameter("error");
                String SHIELD_REQ_MSG = "Sent you a connection request";
                String SHIELD_NO_MSGS = "No messages yet.";
                %>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <title>Interests & Messages - SoulNest</title>
                    <link rel="stylesheet" href="../css/style.css?v=6.5">
                    <link
                        href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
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

                        .message-card {
                            background: white;
                            border-radius: 20px;
                            padding: 1.5rem;
                            display: flex;
                            align-items: center;
                            justify-content: space-between;
                            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.03);
                            border: 1px solid #f0f0f0;
                            transition: 0.3s;
                            margin-bottom: 20px;
                        }

                        .user-avatar {
                            width: 55px;
                            height: 55px;
                            border-radius: 50%;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            font-size: 1.2rem;
                            font-weight: 700;
                        }

                        .section-title {
                            font-size: 1.3rem;
                            font-weight: 800;
                            color: #1a1a1a;
                            margin: 2rem 0 1.5rem;
                            display: flex;
                            align-items: center;
                            gap: 12px;
                            border-left: 5px solid #e63946;
                            padding-left: 15px;
                        }

                        .btn-action {
                            padding: 0.6rem 1.2rem;
                            border-radius: 12px;
                            font-weight: 600;
                            font-size: 0.85rem;
                            text-decoration: none;
                            transition: 0.2s;
                            display: inline-flex;
                            align-items: center;
                            gap: 5px;
                        }

                        .unread-style {
                            font-weight: 700;
                            color: #1a1a1a !important;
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
                            <li><a href="interests.jsp" class="active">Messages & Interests
                                    <% if(totalNotif> 0) { %>
                                        <span
                                            style="background:#e53e3e; color:white; padding:2px 8px; border-radius:10px; font-size:0.75rem; margin-left:5px;">
                                            <%= totalNotif %>
                                        </span>
                                        <% } %>
                                </a></li>
                            <li><a href="plans.jsp">Membership</a></li>
                        </ul>
                        <div class="auth-buttons">
                            <a href="../logout" class="btn btn-primary"
                                style="background:#e63946; border:none; border-radius:12px; padding:8px 20px;">Logout</a>
                        </div>
                    </nav>

                    <div class="dashboard-grid">
                        <aside class="sidebar-premium">
                            <h3
                                style="color:#1a1a1a; font-size:1.1rem; margin-bottom:20px; letter-spacing:1px; font-weight:800; border-bottom:3px solid #e63946; padding-bottom:8px; display:inline-block;">
                                QUICK ACCESS</h3>
                            <div style="display:flex; flex-direction:column; gap:8px;">
                                <a href="dashboard.jsp" class="sidebar-link">🏠 Dashboard</a>
                                <a href="profile.jsp" class="sidebar-link">👤 Profile Settings</a>
                                <a href="photos.jsp" class="sidebar-link">🖼️ My Gallery</a>
                                <a href="interests.jsp" class="sidebar-link active"><span>📩 Inbox</span>
                                    <% if(totalNotif> 0) { %>
                                        <span
                                            style="background:#fff; color:#e63946; padding:2px 10px; border-radius:12px; font-size:0.75rem; font-weight:800;">
                                            <%= totalNotif %>
                                        </span>
                                        <% } %>
                                </a>
                                <a href="search.jsp" class="sidebar-link">🔍 Find Matches</a>
                                <a href="plans.jsp" class="sidebar-link">💎 Get Premium</a>
                            </div>
                        </aside>

                        <main class="main-content">
                            <header style="margin-bottom: 3rem;">
                                <h1
                                    style="font-size: 4rem; font-weight: 400; color: #1a1a1a; margin: 0; font-family: 'Great Vibes', cursive; letter-spacing: 2px;">
                                    Inbox & Activity</h1>
                                <p style="color: #666; font-size: 1.1rem; margin-top: -5px;">Manage your connections and
                                    conversations securely.</p>
                            </header>

                            <% if(msg !=null) { %>
                                <div
                                    style="background:#e6fffa; color:#234e52; padding:1.2rem; border-radius:18px; margin-bottom:2rem; border-left:5px solid #38b2ac; font-weight:500;">
                                    ✅ <%= msg %>
                                </div>
                                <% } %>

                                    <% if(err !=null) { %>
                                        <div
                                            style="background:#fff5f5; color:#c53030; padding:1.2rem; border-radius:18px; margin-bottom:2rem; border-left:5px solid #e53e3e; font-weight:500;">
                                            ⚠️ <%= err %>
                                        </div>
                                        <% } %>

                                            <% if(!pending.isEmpty()) { %>
                                                <h3 class="section-title">Received Requests (<%= pending.size() %>)</h3>
                                                <% for(Map<String, Object> r : pending) {
                                                    String n = (String)r.get("full_name");
                                                    String r_id = String.valueOf(r.get("interest_id"));
                                                    String s_id = String.valueOf(r.get("sender_id"));
                                                    String init = (n != null && !n.isEmpty()) ? n.substring(0,1) : "U";
                                                    %>
                                                    <div class="message-card">
                                                        <div style="display:flex; align-items:center; gap:20px;">
                                                            <div class="user-avatar"
                                                                style="background:#E6FFFA; color:#2C7A7B;">
                                                                <%= init %>
                                                            </div>
                                                            <div>
                                                                <span
                                                                    style="font-weight:700; color:#1a1a1a; display:block;">
                                                                    <%= n %>
                                                                </span>
                                                                <p style="margin:0; font-size:0.9rem; color:#666;">
                                                                    <%= SHIELD_REQ_MSG %>
                                                                </p>
                                                            </div>
                                                        </div>
                                                        <div style="text-align:right;">
                                                            <div style="display:flex; gap:10px; margin-bottom:10px;">
                                                                <a href="update-interest-action.jsp?id=<%= r_id %>&status=ACCEPTED"
                                                                    class="btn-action"
                                                                    style="background:#48bb78; color:white;">Accept</a>
                                                                <a href="update-interest-action.jsp?id=<%= r_id %>&status=REJECTED"
                                                                    class="btn-action"
                                                                    style="background:#edf2f7; color:#4a5568;">Ignore</a>
                                                            </div>
                                                            <a href="view-profile.jsp?id=<%= s_id %>"
                                                                style="color:#4a00e0; font-size:0.85rem; font-weight:600; text-decoration:none;">View
                                                                Profile →</a>
                                                        </div>
                                                    </div>
                                                    <% } %>
                                                        <% } %>

                                                            <h3 class="section-title">Connected Matches</h3>
                                                            <% if(connected.isEmpty()) { %>
                                                                <div
                                                                    style="text-align:center; padding:5rem; background:white; border-radius:30px; border:2px dashed #cbd5e0;">
                                                                    <span style="font-size:4rem;">💌</span>
                                                                    <h3 style="margin-top:20px;">Find Your Soulmate</h3>
                                                                    <p style="color:#666;">Start searching and sending
                                                                        interests to see matches here!</p>
                                                                    <a href="search.jsp" class="btn btn-primary"
                                                                        style="margin-top:20px; border-radius:15px;">Search
                                                                        Profiles</a>
                                                                </div>
                                                                <% } else { %>
                                                                    <% for(Map<String, Object> c : connected) {
                                                                        String pid =
                                                                        String.valueOf(c.get("partner_id"));
                                                                        String pn = (String)c.get("full_name");
                                                                        String pi = (pn != null && !pn.isEmpty()) ?
                                                                        pn.substring(0,1) : "U";
                                                                        Message m =
                                                                        messageDAO.getLatestMessage(user.getUserId(),
                                                                        Integer.parseInt(pid));
                                                                        String txt = (m != null) ? m.getMessageText() :
                                                                        SHIELD_NO_MSGS;
                                                                        if(m != null && m.getSenderId() ==
                                                                        user.getUserId()) txt = "You: " + txt;
                                                                        boolean isUnread = (m != null && !m.isRead() &&
                                                                        m.getReceiverId() == user.getUserId());
                                                                        String msgTime = (m != null && m.getSentAt() !=
                                                                        null) ? String.valueOf(m.getSentAt()) : "";
                                                                        String rowClass = isUnread ? "unread-style" :
                                                                        "";
                                                                        %>
                                                                        <div class="message-card">
                                                                            <div
                                                                                style="display:flex; align-items:center; gap:20px;">
                                                                                <div class="user-avatar"
                                                                                    style="background:#f5f3ff; color:#4a00e0;">
                                                                                    <%= pi %>
                                                                                </div>
                                                                                <div>
                                                                                    <span
                                                                                        style="font-weight:700; color:#1a1a1a; display:block;">
                                                                                        <%= pn %>
                                                                                    </span>
                                                                                    <p class="<%= rowClass %>"
                                                                                        style="margin:0; font-size:0.9rem; color:#666;">
                                                                                        <%= txt %>
                                                                                    </p>
                                                                                </div>
                                                                            </div>
                                                                            <div style="text-align:right;">
                                                                                <% if(m !=null) { %>
                                                                                    <span
                                                                                        style="font-size:0.75rem; color:#a0aec0; display:block; margin-bottom:8px;">
                                                                                        <%= msgTime %>
                                                                                            <% if(isUnread) { %><b
                                                                                                    style="color:#e53e3e; margin-left:5px;">●
                                                                                                    NEW</b>
                                                                                                <% } %>
                                                                                    </span>
                                                                                    <% } %>
                                                                                        <div
                                                                                            style="display:flex; gap:8px;">
                                                                                            <a href="view-profile.jsp?id=<%= pid %>"
                                                                                                class="btn-action"
                                                                                                style="background:#edf2f7; color:#4a5568;"
                                                                                                title="Profile">👤</a>
                                                                                            <a href="javascript:void(0)"
                                                                                                onclick="startVideoCall('<%= pn %>')"
                                                                                                class="btn-action"
                                                                                                style="background:#edf2f7; color:#4a5568;"
                                                                                                title="Video Call">📹</a>
                                                                                            <a href="chat.jsp?id=<%= pid %>"
                                                                                                class="btn-action"
                                                                                                style="background:#e63946; color:white;">Start
                                                                                                Chat 💬</a>
                                                                                        </div>
                                                                            </div>
                                                                        </div>
                                                                        <% } %>
                                                                            <% } %>
                        </main>
                    </div>
                    <!-- Video Call Overlay -->
                    <div id="videoOverlay"
                        style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(255,255,255,0.98); z-index:1000; flex-direction:column; align-items:center; justify-content:center; backdrop-filter:blur(20px); opacity:0; transition: opacity 0.5s;">
                        <div id="connectingText"
                            style="color:#1a1a1a; font-size:1.5rem; margin-bottom:20px; font-weight:300; letter-spacing:2px; animation: blink 1.5s infinite;">
                            CONNECTING CAMERA...</div>
                        <div
                            style="position:relative; width:90%; max-width:1000px; height:80vh; background:#f0f0f0; border-radius:35px; overflow:hidden; border:1px solid rgba(0,0,0,0.05); box-shadow:0 30px 60px rgba(0,0,0,0.1);">
                            <video id="localVideo" autoplay playsinline muted
                                style="width:100%; height:100%; object-fit:cover; display:none;"></video>

                            <div id="callControls"
                                style="position:absolute; bottom:50px; left:50%; transform:translateX(-50%); display:none; gap:25px; align-items:center;">
                                <button onclick="endVideoCall()"
                                    style="background:#ff3b30; color:white; border:none; width:75px; height:75px; border-radius:50%; cursor:pointer; display:flex; align-items:center; justify-content:center; box-shadow:0 10px 30px rgba(255,59,48,0.3); transition:0.3s;"
                                    onmouseover="this.style.transform='scale(1.1)';"
                                    onmouseout="this.style.transform='scale(1)';">
                                    <span style="font-size:2rem; color:white; display:block;">✕</span>
                                </button>
                            </div>

                            <div id="callHeader"
                                style="position:absolute; top:40px; left:40px; display:none; align-items:center; gap:15px; background:rgba(255,255,255,0.8); padding:12px 25px; border-radius:25px; backdrop-filter:blur(10px); border:1px solid rgba(0,0,0,0.05); box-shadow:0 5px 15px rgba(0,0,0,0.05);">
                                <div
                                    style="width:10px; height:10px; background:#34c759; border-radius:50%; animation: pulse 1.5s infinite;">
                                </div>
                                <span id="callingName"
                                    style="color:#1a1a1a; font-weight:600; font-size:0.9rem; letter-spacing:1px; text-transform:uppercase;">Live
                                    Call</span>
                            </div>
                        </div>
                    </div>

                    <style>
                        @keyframes pulse {
                            0% {
                                transform: scale(1);
                                opacity: 1;
                            }

                            50% {
                                transform: scale(1.6);
                                opacity: 0.4;
                            }

                            100% {
                                transform: scale(1);
                                opacity: 1;
                            }
                        }

                        @keyframes blink {

                            0%,
                            100% {
                                opacity: 1;
                            }

                            50% {
                                opacity: 0.3;
                            }
                        }
                    </style>

                    <script>
                        let localStream;
                        async function startVideoCall(n) {
                            const overlay = document.getElementById('videoOverlay');
                            const video = document.getElementById('localVideo');
                            const connText = document.getElementById('connectingText');
                            const callControls = document.getElementById('callControls');
                            const callHeader = document.getElementById('callHeader');
                            const callingName = document.getElementById('callingName');

                            callingName.innerText = "Live with " + n;
                            overlay.style.display = 'flex';
                            setTimeout(() => overlay.style.opacity = '1', 10);

                            try {
                                localStream = await navigator.mediaDevices.getUserMedia({ video: true, audio: true });
                                video.srcObject = localStream;
                                video.style.display = 'block';
                                connText.style.display = 'none';
                                callControls.style.display = 'flex';
                                callHeader.style.display = 'flex';
                            } catch (err) {
                                console.error("Error accessing media devices.", err);
                                overlay.style.display = 'none';
                                alert('Camera Access Denied: Please enable your camera in browser settings.');
                            }
                        }

                        function endVideoCall() {
                            const overlay = document.getElementById('videoOverlay');
                            if (localStream) {
                                localStream.getTracks().forEach(track => track.stop());
                            }
                            overlay.style.opacity = '0';
                            setTimeout(() => {
                                overlay.style.display = 'none';
                                document.getElementById('localVideo').style.display = 'none';
                                document.getElementById('connectingText').style.display = 'block';
                                document.getElementById('callControls').style.display = 'none';
                                document.getElementById('callHeader').style.display = 'none';
                            }, 500);
                        }
                    </script>
                </body>

                </html>