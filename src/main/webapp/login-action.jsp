<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.dao.UserDAO, com.soulnest.model.User, java.net.URLEncoder" %>
        <% String e=request.getParameter("email"); String p=request.getParameter("password"); UserDAO ud=new UserDAO();
            User u=ud.login(e, p); if (u !=null) { session.setAttribute("user", u); if ("ADMIN".equals(u.getRole())) {
            response.sendRedirect("admin/dashboard.jsp"); } else { response.sendRedirect("user/dashboard.jsp"); } } else
            { String msg=URLEncoder.encode("Invalid email or password", "UTF-8" );
            response.sendRedirect("login.jsp?error=" + msg);
}
%>