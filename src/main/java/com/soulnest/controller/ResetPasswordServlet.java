package com.soulnest.controller;

import com.soulnest.dao.UserDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;

@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (email == null || email.trim().isEmpty()) {
            response.sendRedirect("forgot-password.jsp");
            return;
        }

        if (password != null && password.equals(confirmPassword)) {
            if (userDAO.updatePassword(email, password)) {
                response.sendRedirect(
                        "login.jsp?msg=" + URLEncoder.encode("Password reset successful! Please login.", "UTF-8"));
            } else {
                response.sendRedirect("reset-password.jsp?email=" + URLEncoder.encode(email, "UTF-8") + "&error="
                        + URLEncoder.encode("Failed to update password. Please try again.", "UTF-8"));
            }
        } else {
            response.sendRedirect("reset-password.jsp?email=" + URLEncoder.encode(email, "UTF-8") + "&error="
                    + URLEncoder.encode("Passwords do not match.", "UTF-8"));
        }
    }
}
