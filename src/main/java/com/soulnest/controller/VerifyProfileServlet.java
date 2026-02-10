package com.soulnest.controller;

import com.soulnest.dao.ProfileDAO;
import com.soulnest.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin/verify-profile")
public class VerifyProfileServlet extends HttpServlet {
    private ProfileDAO profileDAO = new ProfileDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("../login.jsp");
            return;
        }

        int targetUserId = Integer.parseInt(request.getParameter("id"));
        boolean status = Boolean.parseBoolean(request.getParameter("status"));

        if (profileDAO.toggleVerification(targetUserId, status)) {
            response.sendRedirect("users.jsp?msg=Verification updated successfully!");
        } else {
            response.sendRedirect("users.jsp?error=Failed to update verification.");
        }
    }
}
