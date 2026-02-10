package com.soulnest.controller;

import com.soulnest.dao.UserDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");

        if (userDAO.checkEmail(email)) {
            response.sendRedirect("reset-password.jsp?email=" + URLEncoder.encode(email, "UTF-8"));
        } else {
            response.sendRedirect(
                    "forgot-password.jsp?error=" + URLEncoder.encode("Email ID not registered with us.", "UTF-8"));
        }
    }
}
