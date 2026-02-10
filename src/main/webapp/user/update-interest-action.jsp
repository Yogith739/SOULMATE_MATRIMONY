<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.soulnest.dao.*,com.soulnest.model.*,java.net.URLEncoder" %>
<%
    User u = (User) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    try {
        InterestDAO idao = new InterestDAO();
        String idStr = request.getParameter("id");
        String st = request.getParameter("status");
        
        if (idStr == null || st == null) {
            response.sendRedirect("interests.jsp?error=" + URLEncoder.encode("Invalid Parameters", "UTF-8"));
            return;
        }
        
        int id = Integer.parseInt(idStr);
        if (idao.updateInterestStatus(id, st)) {
            response.sendRedirect("interests.jsp?msg=" + URLEncoder.encode("Interest updated successfully!", "UTF-8"));
        } else {
            response.sendRedirect("interests.jsp?error=" + URLEncoder.encode("Update failed", "UTF-8"));
        }
    } catch (Exception ex) {
        ex.printStackTrace();
        String em = ex.getMessage() != null ? ex.getMessage() : "Error";
        response.sendRedirect("interests.jsp?error=" + URLEncoder.encode(em, "UTF-8"));
    }
%>
