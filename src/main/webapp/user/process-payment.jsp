<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.soulnest.model.User, com.soulnest.model.Subscription, com.soulnest.dao.SubscriptionDAO, java.sql.Date, java.util.Calendar, java.net.URLEncoder, java.util.Random" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"USER".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String plan = request.getParameter("plan");
    String priceStr = request.getParameter("price");
    String monthsStr = request.getParameter("months");
    String paymentMethod = request.getParameter("payment-method");

    if (plan == null || priceStr == null || monthsStr == null || paymentMethod == null) {
        response.sendRedirect("plans.jsp?error=" + URLEncoder.encode("Invalid payment request", "UTF-8"));
        return;
    }

    try {
        Thread.sleep(1500 + new Random().nextInt(1000));
        double amount = Double.parseDouble(priceStr);
        int months = Integer.parseInt(monthsStr);
        double totalAmount = amount * 1.18;

        Subscription sub = new Subscription();
        sub.setUserId(user.getUserId());
        sub.setPlanName(plan);
        sub.setAmount(totalAmount);
        
        Date today = new Date(System.currentTimeMillis());
        sub.setStartDate(today);
        Calendar cal = Calendar.getInstance();
        cal.setTime(today);
        cal.add(Calendar.MONTH, months);
        sub.setExpiryDate(new Date(cal.getTimeInMillis()));
        sub.setStatus("ACTIVE");

        SubscriptionDAO dao = new SubscriptionDAO();
        if (dao.addSubscription(sub)) {
            String txnId = "TXN" + System.currentTimeMillis() + (100 + new Random().nextInt(899));
            response.sendRedirect("payment-success.jsp?txnId=" + txnId + "&plan=" + URLEncoder.encode(plan, "UTF-8") + "&amount=" + totalAmount + "&method=" + URLEncoder.encode(paymentMethod, "UTF-8"));
        } else {
            response.sendRedirect("payment-failed.jsp?error=" + URLEncoder.encode("Database Error", "UTF-8"));
        }
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("payment-failed.jsp?error=" + URLEncoder.encode("Payment failed: " + e.getMessage(), "UTF-8"));
    }
%>
