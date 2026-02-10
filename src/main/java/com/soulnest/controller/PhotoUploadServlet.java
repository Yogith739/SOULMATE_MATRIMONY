package com.soulnest.controller;

import com.soulnest.dao.PhotoDAO;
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
import java.util.Collection;

@WebServlet("/upload-photo")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50 // 50MB
)
public class PhotoUploadServlet extends HttpServlet {
    private PhotoDAO photoDAO = new PhotoDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String uploadSubDir = "uploads";
        String applicationPath = request.getServletContext().getRealPath("");
        String uploadFilePath = applicationPath + File.separator + uploadSubDir;

        File uploadDir = new File(uploadFilePath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        boolean success = false;
        try {
            Collection<Part> parts = request.getParts();
            for (Part part : parts) {
                String fileName = getFileName(part);
                if (fileName != null && !fileName.isEmpty()) {
                    String newFileName = System.currentTimeMillis() + "_" + fileName.replaceAll("\\s+", "_");
                    String dbSavePath = uploadSubDir + "/" + newFileName;
                    String fullSavePath = uploadFilePath + File.separator + newFileName;

                    part.write(fullSavePath);

                    boolean isProfile = "true".equals(request.getParameter("isProfile"));
                    if (photoDAO.uploadPhoto(user.getUserId(), dbSavePath, isProfile)) {
                        success = true;
                    }
                }
            }

            if (success) {
                response.sendRedirect(request.getContextPath() + "/user/photos.jsp?msg=Photo+uploaded+successfully.");
            } else {
                response.sendRedirect(
                        request.getContextPath() + "/user/photos.jsp?error=No+file+selected+or+upload+failed.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/user/photos.jsp?error=An+error+occurred+during+upload.");
        }
    }

    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] tokens = contentDisp.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return null;
    }
}
