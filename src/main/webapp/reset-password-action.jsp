<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.dao.UserDAO, java.net.URLEncoder" %>
        <% String email=request.getParameter("email"); String pw=request.getParameter("password"); String
            cpw=request.getParameter("confirmPassword"); if(email==null || email.trim().isEmpty()) {
            response.sendRedirect("forgot-password.jsp"); return; } UserDAO userDAO=new UserDAO(); if (pw !=null &&
            pw.equals(cpw)) { if (userDAO.updatePassword(email, pw)) { String
            m1="Password reset successful! Please login." ;
            response.sendRedirect("login.jsp?msg=" + URLEncoder.encode(m1,"UTF-8")); } else { String
            e1="Failed to update password. Please try again." ;
            response.sendRedirect("reset-password.jsp?email=" + URLEncoder.encode(email,"UTF-8") + "&error=" +
            URLEncoder.encode(e1, "UTF-8" )); } } else { String e2="Passwords do not match." ;
            response.sendRedirect("reset-password.jsp?email=" + URLEncoder.encode(email,"UTF-8") + "&error=" +
            URLEncoder.encode(e2, "UTF-8" )); } %>
