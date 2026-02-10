<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.soulnest.model.User, com.soulnest.model.Subscription, com.soulnest.dao.SubscriptionDAO, java.sql.*, java.util.Calendar, java.net.URLEncoder, com.soulnest.util.DBConnection" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"USER".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    String plan = request.getParameter("plan");
    String priceStr = request.getParameter("price");
    String monthsStr = request.getParameter("months");
    
    if (plan != null && priceStr != null && monthsStr != null) {
        try {
            double amount = Double.parseDouble(priceStr);
            int months = Integer.parseInt(monthsStr);
            
            // Test database connection first
            Connection conn = DBConnection.getConnection();
            if (conn == null) {
                response.sendRedirect("plans.jsp?error=" + URLEncoder.encode("Database connection failed!", "UTF-8"));
                return;
            }
            
            // Check if subscriptions table exists
            DatabaseMetaData meta = conn.getMetaData();
            ResultSet rs = meta.getTables(null, null, "subscriptions", null);
            if (!rs.next()) {
                response.sendRedirect("plans.jsp?error=" + URLEncoder.encode("Subscriptions table does not exist! Please run setup-subscriptions.jsp first.", "UTF-8"));
                return;
            }
            rs.close();
            conn.close();
            
            // Create subscription
            Subscription sub = new Subscription();
            sub.setUserId(user.getUserId());
            sub.setPlanName(plan);
            sub.setAmount(amount);
            
            Date today = new Date(System.currentTimeMillis());
            sub.setStartDate(today);
            
            Calendar cal = Calendar.getInstance();
            cal.setTime(today);
            cal.add(Calendar.MONTH, months);
            sub.setExpiryDate(new Date(cal.getTimeInMillis()));
            sub.setStatus("ACTIVE");
            
            SubscriptionDAO dao = new SubscriptionDAO();
            if (dao.addSubscription(sub)) {
                String msg = "Congratulations! You are now a " + plan + " member.";
                response.sendRedirect("dashboard.jsp?msg=" + URLEncoder.encode(msg, "UTF-8"));
            } else {
                response.sendRedirect("plans.jsp?error=" + URLEncoder.encode("Failed to insert subscription. Check Tomcat logs for SQL errors.", "UTF-8"));
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("plans.jsp?error=" + URLEncoder.encode("Error: " + e.getMessage(), "UTF-8"));
        }
    } else {
        response.sendRedirect("plans.jsp");
    }
%>
