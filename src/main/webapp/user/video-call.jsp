<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.net.URLEncoder" %>
        <% User u=(User)session.getAttribute("user"); if(u==null){response.sendRedirect("../login.jsp");return;} String
            tIdStr=request.getParameter("id"); if(tIdStr==null){response.sendRedirect("interests.jsp");return;} int
            tId=Integer.parseInt(tIdStr); ProfileDAO pd=new ProfileDAO(); Profile tp=pd.getProfileByUserId(tId);
            if(tp==null){response.sendRedirect("interests.jsp");return;} String tName=tp.getFullName(); int
            u1=u.getUserId(); int min=Math.min(u1,tId); int max=Math.max(u1,tId); String room="SoulCall-"
            +min+"-"+max;String enc="UTF-8" ; String callUrl="https://meet.jit.si/" +room+"#userInfo.displayName="+URLEncoder.encode(u.getEmail(),enc);
%><!DOCTYPE html><html><head><title>Video Call with <%=tName%></title>
<link href=" https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
            <style>
                body {
                    font-family: 'Poppins', sans-serif;
                    background: #1a1a1a;
                    margin: 0;
                    color: white;
                }

                .call-container {
                    height: 100vh;
                    display: flex;
                    flex-direction: column;
                }

                .call-header {
                    padding: 1rem 2rem;
                    background: #000;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .jitsi-frame {
                    flex: 1;
                    border: none;
                }

                .close-btn {
                    background: #e53e3e;
                    color: white;
                    padding: 0.6rem 1.5rem;
                    border-radius: 10px;
                    text-decoration: none;
                    font-weight: 700;
                    font-size: 0.9rem;
                }
            </style>
            </head>

            <body>
                <div class="call-container">
                    <div class="call-header">
                        <div><strong>Video Call: <%=tName%></strong></div>
                        <div style="display: flex; gap: 15px; align-items: center;">
                            <a href="../index.jsp" style="color: #64748b; text-decoration: none; font-size: 0.9rem;">🏠
                                Home</a>
                            <a href="interests.jsp" class="close-btn">End Call</a>
                        </div>
                    </div>
                    <iframe class="jitsi-frame" src="<%=callUrl%>"
                        allow="camera; microphone; fullscreen; display-capture; autoplay"></iframe>
                </div>
            </body>

            </html>