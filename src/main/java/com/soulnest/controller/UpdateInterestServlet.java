package com.soulnest.controller;

import com.soulnest.dao.InterestDAO;
import com.soulnest.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

// @WebServlet("/user/UpdateInterest")
public class UpdateInterestServlet extends HttpServlet {
    private InterestDAO interestDAO = new InterestDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int interestId = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");

            if (interestDAO.updateInterestStatus(interestId, status)) {
                response.sendRedirect(
                        request.getContextPath() + "/user/interests.jsp?msg=Interest updated successfully");
            } else {
                response.sendRedirect(request.getContextPath() + "/user/interests.jsp?error=Operation failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/user/interests.jsp?error=invalid_data");
        }
    }
}
