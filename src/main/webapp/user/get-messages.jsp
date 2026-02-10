<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.List" %>
        <% User u=(User) session.getAttribute("user"); if (u==null) return; String tIdStr=request.getParameter("id"); if
            (tIdStr==null || tIdStr.trim().isEmpty()) return; try { int tId=Integer.parseInt(tIdStr); MessageDAO md=new
            MessageDAO(); md.markAsRead(u.getUserId(), tId); List<Message> history = md.getChatHistory(u.getUserId(),
            tId);
            for (Message m : history) {
            boolean isS = m.getSenderId() == u.getUserId();
            String cls = isS ? "sent" : "received";
            String alg = isS ? "right" : "left";
            %>
            <div class="msg <%= cls %>">
                <%= m.getMessageText() %>
                    <div style="font-size:0.7rem; margin-top:5px; opacity:0.6; text-align: <%= alg %>;">
                        <%= m.getSentAt() %>
                    </div>
            </div>
            <% } } catch (Exception e) { // Log error or ignore invalid IDs } %>