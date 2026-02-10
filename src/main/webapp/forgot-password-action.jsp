<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.dao.UserDAO, java.net.URLEncoder" %>
        <% String email=request.getParameter("email"); UserDAO userDAO=new UserDAO(); String
            err="Email ID not registered with us." ; if (userDAO.checkEmail(email)) {
            response.sendRedirect("reset-password.jsp?email=" + URLEncoder.encode(email,"UTF-8")); } else {
            response.sendRedirect("forgot-password.jsp?error=" + URLEncoder.encode(err,"UTF-8")); } %>
