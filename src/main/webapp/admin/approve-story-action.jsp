<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.dao.SuccessStoryDAO, com.soulnest.model.User, java.net.URLEncoder" %>
        <% User usr=(User) session.getAttribute("user"); if (usr==null || !"ADMIN".equals(usr.getRole())) {
            response.sendRedirect("../login.jsp"); return; } String sIdS=request.getParameter("id"); String
            act=request.getParameter("action"); if (sIdS !=null && act !=null) { int sId=Integer.parseInt(sIdS);
            SuccessStoryDAO dao=new SuccessStoryDAO(); boolean ok=false; String m="" ; if ("approve".equals(act)) {
            ok=dao.updateStoryStatus(sId, "APPROVED" ); m="Story approved successfully!" ; } else if
            ("reject".equals(act)) { ok=dao.updateStoryStatus(sId, "REJECTED" ); m="Story rejected." ; } else if
            ("delete".equals(act)) { ok=dao.deleteStory(sId); m="Story deleted successfully!" ; } if (ok) { String
            url="manage-stories.jsp?msg=" + URLEncoder.encode(m, "UTF-8" ); response.sendRedirect(url); } else { String
            err="Action failed. Please try again." ; String url="manage-stories.jsp?msg=" +
            URLEncoder.encode(err, "UTF-8" ); response.sendRedirect(url); } } else {
            response.sendRedirect("manage-stories.jsp"); } %>