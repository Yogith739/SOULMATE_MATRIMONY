package com.soulnest.controller;

import com.soulnest.dao.PhotoDAO;
import com.soulnest.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/delete-photo")
public class DeletePhotoServlet extends HttpServlet {
    private PhotoDAO photoDAO = new PhotoDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int photoId = Integer.parseInt(request.getParameter("photoId"));
            if (photoDAO.deletePhoto(photoId, user.getUserId())) {
                response.sendRedirect(request.getContextPath() + "/user/photos.jsp?msg=Photo+deleted+successfully.");
            } else {
                response.sendRedirect(request.getContextPath() + "/user/photos.jsp?error=Failed+to+delete+photo.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/user/photos.jsp?error=Invalid+request.");
        }
    }
}
