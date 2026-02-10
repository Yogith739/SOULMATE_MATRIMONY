<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.List, java.net.URLEncoder" %>
        <% User u=(User)session.getAttribute("user"); if(u==null) { response.sendRedirect("../login.jsp"); return; }
            String tIdStr=request.getParameter("id"); if(tIdStr==null || tIdStr.trim().isEmpty()) {
            response.sendRedirect("interests.jsp"); return; } int tId=Integer.parseInt(tIdStr); MessageDAO md=new
            MessageDAO(); ProfileDAO pd=new ProfileDAO(); Profile tp=pd.getProfileByUserId(tId); if(tp==null) {
            response.sendRedirect("interests.jsp"); return; } String targetName=tp.getFullName();
            if("POST".equalsIgnoreCase(request.getMethod())) { String txt=request.getParameter("msg"); if(txt !=null &&
            !txt.trim().isEmpty()) { Message m=new Message(); m.setSenderId(u.getUserId()); m.setReceiverId(tId);
            m.setMessageText(txt); boolean sent=md.sendMessage(m); String
            requestedWith=request.getHeader("X-Requested-With"); if ("XMLHttpRequest".equals(requestedWith) || "true"
            .equals(request.getParameter("ajax"))) { out.print(sent ? "OK" : "ERROR" ); return; }
            response.sendRedirect("chat.jsp?id=" + tId);
            return;
        }
    }
    md.markAsRead(u.getUserId(), tId);
    List<Message> history = md.getChatHistory(u.getUserId(), tId);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Chat with <%=targetName%> - V2</title>
    <link href=" https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
            <style>
                body {
                    font-family: 'Poppins', sans-serif;
                    background: #fff5f5;
                    margin: 0;
                }

                .chat-container {
                    max-width: 800px;
                    margin: 2rem auto;
                    background: white;
                    border-radius: 20px;
                    display: flex;
                    flex-direction: column;
                    height: 85vh;
                    box-shadow: 0 15px 35px rgba(229, 62, 62, 0.1);
                    border: 1px solid #ffe5e5;
                }

                .chat-header {
                    padding: 1.2rem 1.5rem;
                    background: linear-gradient(135deg, #e53e3e 0%, #c53030 100%);
                    color: white;
                    border-radius: 20px 20px 0 0;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .chat-body {
                    flex: 1;
                    padding: 1.5rem;
                    overflow-y: auto;
                    display: flex;
                    flex-direction: column;
                    gap: 1rem;
                    background: #fffafb;
                }

                .msg {
                    max-width: 70%;
                    padding: 0.8rem 1.2rem;
                    border-radius: 18px;
                    font-size: 0.95rem;
                    line-height: 1.4;
                    position: relative;
                }

                .msg.sent {
                    align-self: flex-end;
                    background: #e53e3e;
                    color: white;
                    border-bottom-right-radius: 4px;
                    box-shadow: 0 4px 10px rgba(229, 62, 62, 0.2);
                }

                .msg.received {
                    align-self: flex-start;
                    background: white;
                    color: #333;
                    border-bottom-left-radius: 4px;
                    border: 1px solid #f0f0f0;
                    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.03);
                }

                .chat-footer {
                    padding: 1.2rem;
                    border-top: 1px solid #eee;
                    display: flex;
                    gap: 12px;
                    background: white;
                    border-radius: 0 0 20px 20px;
                }

                .chat-input {
                    flex: 1;
                    padding: 0.8rem 1.5rem;
                    border: 1px solid #eee;
                    border-radius: 30px;
                    outline: none;
                    font-family: inherit;
                    transition: 0.3s;
                }

                .chat-input:focus {
                    border-color: #e53e3e;
                    box-shadow: 0 0 0 3px rgba(229, 62, 62, 0.1);
                }

                .send-btn {
                    background: #e53e3e;
                    color: white;
                    border: none;
                    padding: 0.8rem 1.8rem;
                    border-radius: 30px;
                    font-weight: 600;
                    cursor: pointer;
                    transition: 0.3s;
                }

                .send-btn:hover {
                    background: #c53030;
                    transform: translateY(-2px);
                }

                .action-btn {
                    background: rgba(255, 255, 255, 0.2);
                    color: white;
                    border: none;
                    padding: 8px 15px;
                    border-radius: 12px;
                    cursor: pointer;
                    font-size: 0.85rem;
                    font-weight: 600;
                    text-decoration: none;
                    transition: 0.3s;
                    display: flex;
                    align-items: center;
                    gap: 6px;
                }

                .action-btn:hover {
                    background: rgba(255, 255, 255, 0.3);
                    transform: translateY(-1px);
                }

                .close-btn {
                    color: white;
                    text-decoration: none;
                    font-size: 1.2rem;
                    opacity: 0.8;
                    transition: 0.3s;
                }

                .close-btn:hover {
                    opacity: 1;
                    filter: drop-shadow(0 0 5px white);
                }
            </style>
            </head>

            <body>
                <div class="chat-container">
                    <div class="chat-header">
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div
                                style="width: 40px; height: 40px; background: rgba(255,255,255,0.2); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; border: 2px solid rgba(255,255,255,0.3);">
                                <%=targetName.charAt(0)%>
                            </div>
                            <div>
                                <div style="font-weight: 700; font-size: 1.1rem;">
                                    <%=targetName%>
                                </div>
                                <div style="font-size: 0.75rem; opacity: 0.8;">Active Now</div>
                            </div>
                        </div>
                        <div style="display:flex; align-items:center; gap:15px;">
                            <a href="../index.jsp" class="action-btn"
                                style="background: rgba(255,255,255,0.15); border: 1px solid rgba(255,255,255,0.2);">🏠
                                Home</a>
                            <a href="javascript:void(0)" onclick="startVideoCall()" class="action-btn">📹 Video Call</a>
                            <a href="interests.jsp" class="close-btn" title="Close Chat">✕</a>
                        </div>
                    </div>
                    <div class="chat-body" id="chatBody">
                        <% for(Message m : history){ boolean isS=m.getSenderId()==u.getUserId(); String cls=isS ? "sent"
                            : "received" ; String alg=isS ? "right" : "left" ; %>
                            <div class="msg <%=cls%>">
                                <%=m.getMessageText()%>
                                    <div style="font-size:0.7rem; margin-top:5px; opacity:0.6; text-align: <%=alg%>; ">
                                        <%=m.getSentAt()%>
                                    </div>
                            </div>
                            <% } %>
                    </div>
                    <form id="chatForm" class="chat-footer">
                        <input type="text" id="msgInput" name="msg" class="chat-input" placeholder="Type a message..."
                            required autocomplete="off">
                        <button type="submit" class="send-btn">Send ➹</button>
                    </form>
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
                                <span style="font-size:2rem; color:white;">✕</span>
                            </button>
                        </div>

                        <div id="callHeader"
                            style="position:absolute; top:40px; left:40px; display:none; align-items:center; gap:15px; background:rgba(255,255,255,0.8); padding:12px 25px; border-radius:25px; backdrop-filter:blur(10px); border:1px solid rgba(0,0,0,0.05); box-shadow:0 5px 15px rgba(0,0,0,0.05);">
                            <div
                                style="width:10px; height:10px; background:#34c759; border-radius:50%; animation: pulse 1.5s infinite;">
                            </div>
                            <span
                                style="color:#1a1a1a; font-weight:600; font-size:0.9rem; letter-spacing:1px; text-transform:uppercase;">Live
                                with <%=targetName%></span>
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
                    const chatBody = document.getElementById('chatBody');
                    const chatForm = document.getElementById('chatForm');
                    const msgInput = document.getElementById('msgInput');
                    const targetId = "<%= tId %>";

                    chatBody.scrollTop = chatBody.scrollHeight;

                    // 1. AJAX Polling to Refresh Messages
                    function refreshMessages() {
                        if (!targetId || targetId == "0") return;
                        fetch(`get-messages.jsp?id=${targetId}`)
                            .then(response => {
                                if (!response.ok) throw new Error("Sync failed with status " + response.status);
                                return response.text();
                            })
                            .then(html => {
                                if (html.includes("Root Cause") || html.includes("Exception")) {
                                    console.error("Server error during sync");
                                    return;
                                }
                                if (html.trim()) {
                                    chatBody.innerHTML = html.trim();
                                    chatBody.scrollTop = chatBody.scrollHeight;
                                }
                            })
                            .catch(err => console.error("Sync error:", err));
                    }

                    // Poll every 3 seconds
                    setInterval(refreshMessages, 3000);

                    // 2. AJAX Form Submission
                    chatForm.addEventListener('submit', (e) => {
                        e.preventDefault();
                        const msg = msgInput.value.trim();
                        if (!msg) return;

                        console.log("Sending message to:", targetId);
                        fetch('chat.jsp?ajax=true&id=' + targetId, {
                            method: 'POST',
                            headers: {
                                'Content-Type': 'application/x-www-form-urlencoded',
                                'X-Requested-With': 'XMLHttpRequest'
                            },
                            body: 'msg=' + encodeURIComponent(msg)
                        })
                            .then(response => {
                                if (!response.ok) {
                                    alert("Failed to send: Server returned " + response.status);
                                    return;
                                }
                                return response.text();
                            })
                            .then(res => {
                                if (res && res.trim() === "OK") {
                                    console.log("Message sent successfully");
                                    msgInput.value = '';
                                    refreshMessages();
                                } else {
                                    console.error("Send failed:", res);
                                    alert("Message could not be saved. Please refresh and try again.");
                                }
                            })
                            .catch(err => {
                                console.error("Network error:", err);
                                alert("Connection lost. Please check your internet.");
                            });
                    });

                    let localStream;

                    async function startVideoCall() {
                        const overlay = document.getElementById('videoOverlay');
                        const video = document.getElementById('localVideo');
                        const connText = document.getElementById('connectingText');
                        const callControls = document.getElementById('callControls');
                        const callHeader = document.getElementById('callHeader');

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
                            alert('Camera Access Denied: Please enable your camera in browser settings to start the call.');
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