package com.soulnest.controller;

import com.soulnest.dao.PhotoDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/UpdatePhoto")
public class UpdatePhotoServlet extends HttpServlet {
    private PhotoDAO photoDAO = new PhotoDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int photoId = Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");

        if (photoDAO.updatePhotoStatus(photoId, status)) {
            response.sendRedirect("photo-approval.jsp?msg=Photo updated");
        } else {
            response.sendRedirect("photo-approval.jsp?error=Failed");
        }
    }
}
