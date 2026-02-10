<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.User" %>
        <% User u=(User) session.getAttribute("user"); %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Session Debug</title>
            </head>

            <body>
                <h2>Current Session</h2>
                <% if (u==null) { %>
                    <p style="color:red;">No user in session!</p>
                    <% } else { %>
                        <p>UserId: <%= u.getUserId() %>
                        </p>
                        <p>Email: <%= u.getEmail() %>
                        </p>
                        <p>Role: <%= u.getRole() %>
                        </p>
                        <% } %>
                            <p>Session ID: <%= session.getId() %>
                            </p>
            </body>

            </html>