<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.soulnest.dao.ProfileDAO, com.soulnest.model.User, java.net.URLEncoder" %>
<%
    User adminUser = (User) session.getAttribute("user");
    if (adminUser == null || !"ADMIN".equals(adminUser.getRole())) {
        response.sendRedirect("../login.jsp");
        return;
    }

    try {
        String idParam = request.getParameter("id");
        String statusParam = request.getParameter("status");
        String enc = "UTF-8";
        
        if (idParam != null && statusParam != null) {
            int tid = Integer.parseInt(idParam);
            boolean stat = Boolean.parseBoolean(statusParam);
            ProfileDAO dao = new ProfileDAO();
            
            if (dao.toggleVerification(tid, stat)) {
                String m = "Verification updated successfully!";
                response.sendRedirect("users.jsp?msg=" + URLEncoder.encode(m, enc));
            } else {
                String e = "Failed to update verification.";
                response.sendRedirect("users.jsp?error=" + URLEncoder.encode(e, enc));
            }
        } else {
            response.sendRedirect("users.jsp?error=" + URLEncoder.encode("Missing parameters", enc));
        }
    } catch (Exception e) {
        response.sendRedirect("users.jsp?error=" + URLEncoder.encode(e.getMessage(), "UTF-8"));
    }
%>
