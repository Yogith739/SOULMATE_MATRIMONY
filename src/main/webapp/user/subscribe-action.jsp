<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.soulnest.model.User, com.soulnest.model.Subscription, com.soulnest.dao.SubscriptionDAO, java.sql.Date, java.util.Calendar, java.net.URLEncoder" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"USER".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String plan = request.getParameter("plan");
    String priceStr = request.getParameter("price");
    String monthsStr = request.getParameter("months");

    if (plan == null || priceStr == null || monthsStr == null) {
        String msg = "Invalid plan selection. Please select a plan again.";
        response.sendRedirect("plans.jsp?error=" + URLEncoder.encode(msg, "UTF-8"));
        return;
    }

    try {
        double amount = Double.parseDouble(priceStr);
        int months = Integer.parseInt(monthsStr);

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
        boolean success = dao.addSubscription(sub);

        if (success) {
            String msg = "Congratulations! Your " + plan + " membership is now active.";
            response.sendRedirect("dashboard.jsp?msg=" + URLEncoder.encode(msg, "UTF-8"));
        } else {
            String msg = "Database Error: Could not save subscription.";
            response.sendRedirect("plans.jsp?error=" + URLEncoder.encode(msg, "UTF-8"));
        }
    } catch (NumberFormatException e) {
        String msg = "Price format error: " + e.getMessage();
        response.sendRedirect("plans.jsp?error=" + URLEncoder.encode(msg, "UTF-8"));
    } catch (Exception e) {
        e.printStackTrace();
        String msg = "Processing Error: " + e.getMessage();
        response.sendRedirect("plans.jsp?error=" + URLEncoder.encode(msg, "UTF-8"));
    }
%>
