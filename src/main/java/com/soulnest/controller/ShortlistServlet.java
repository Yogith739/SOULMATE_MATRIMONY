package com.soulnest.controller;

import com.soulnest.dao.ShortlistDAO;
import com.soulnest.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/user/shortlist-action")
public class ShortlistServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.getWriter().write("LOGIN_REQUIRED");
            return;
        }

        String targetIdStr = request.getParameter("id");
        String action = request.getParameter("action"); // "add" or "remove"

        if (targetIdStr != null && action != null) {
            int targetId = Integer.parseInt(targetIdStr);
            ShortlistDAO dao = new ShortlistDAO();
            boolean success = false;

            if ("add".equals(action)) {
                success = dao.addToShortlist(user.getUserId(), targetId);
            } else if ("remove".equals(action)) {
                success = dao.removeFromShortlist(user.getUserId(), targetId);
            }

            response.getWriter().write(success ? "SUCCESS" : "ERROR");
        }
    }
}
