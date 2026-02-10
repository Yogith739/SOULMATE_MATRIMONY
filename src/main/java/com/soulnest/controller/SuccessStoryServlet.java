package com.soulnest.controller;

import com.soulnest.dao.SuccessStoryDAO;
import com.soulnest.model.SuccessStory;
import com.soulnest.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

@WebServlet("/user/submit-story")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class SuccessStoryServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String partnerName = request.getParameter("partnerName");
        String storyText = request.getParameter("story");
        Part filePart = request.getPart("photo");

        String relativePath = null;
        if (filePart != null && filePart.getSize() > 0) {
            String uploadPath = getServletContext().getRealPath("/") + "uploads" + File.separator + "stories";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists())
                uploadDir.mkdirs();

            String fileName = System.currentTimeMillis() + "_"
                    + Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            filePart.write(uploadPath + File.separator + fileName);
            relativePath = "uploads/stories/" + fileName;
        }

        SuccessStory story = new SuccessStory();
        story.setUserId(user.getUserId());
        story.setPartnerName(partnerName);
        story.setStoryText(storyText);
        story.setPhotoPath(relativePath);

        SuccessStoryDAO dao = new SuccessStoryDAO();
        boolean success = dao.submitStory(story);

        if (success) {
            response.sendRedirect(
                    "dashboard.jsp?msg=Story submitted successfully! Once approved, it will be visible on the home page.");
        } else {
            response.sendRedirect("submit-story.jsp?error=Failed to submit story. Please try again.");
        }
    }
}
