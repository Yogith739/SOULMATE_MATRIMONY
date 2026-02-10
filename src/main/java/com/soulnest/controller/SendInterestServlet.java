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
import java.net.URLEncoder;

@WebServlet("/send-interest")
public class SendInterestServlet extends HttpServlet {
    private InterestDAO interestDAO = new InterestDAO();

    // Safety: Handle GET requests to prevent white screens if the page is refreshed
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/user/dashboard.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // 1. Session Check
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            // 2. Parameter Validation
            String receiverIdStr = request.getParameter("receiverId");
            if (receiverIdStr == null || receiverIdStr.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/user/dashboard.jsp?error=Missing+Receiver+ID");
                return;
            }

            int receiverId = Integer.parseInt(receiverIdStr);
            int senderId = user.getUserId();

            // 3. Logic: Don't allow sending interest to self
            if (senderId == receiverId) {
                response.sendRedirect(request.getContextPath() + "/user/view-profile.jsp?id=" + receiverId
                        + "&error=You+cannot+send+interest+to+yourself");
                return;
            }

            // 4. Database Operation
            if (interestDAO.sendInterest(senderId, receiverId)) {
                // Success - Redirect to dashboard with simple message (no emojis for safety)
                response.sendRedirect(request.getContextPath() + "/user/dashboard.jsp?msg=Interest+sent+successfully");
            } else {
                // Failure - Redirect back to profile
                response.sendRedirect(request.getContextPath() + "/user/view-profile.jsp?id=" + receiverId
                        + "&error=Failed+to+send+interest");
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Fallback - Always redirect to dashboard on system error to avoid white screen
            response.sendRedirect(request.getContextPath() + "/user/dashboard.jsp?error=A+system+error+occurred");
        }
    }
}
