package com.soulnest.controller;

import com.soulnest.dao.UserDAO;
import com.soulnest.dao.ProfileDAO;
import com.soulnest.model.Profile;
import com.soulnest.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.sql.Date;
import java.net.URLEncoder;

@WebServlet("/register")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50 // 50MB
)
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    private ProfileDAO profileDAO = new ProfileDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get Authentication Data (Robustly reading parts for Multipart)
        String email = getStringValue(request, "email");
        String password = getStringValue(request, "password");

        // 2. Get Profile Data
        String fullName = getStringValue(request, "fullName");
        String gender = getStringValue(request, "gender");
        String dobString = getStringValue(request, "dob");
        String religion = getStringValue(request, "religion");
        String caste = getStringValue(request, "caste");
        String motherTongue = getStringValue(request, "motherTongue");
        String city = getStringValue(request, "city");
        String state = getStringValue(request, "state");
        String occupation = getStringValue(request, "occupation");
        String education = getStringValue(request, "education");

        if (fullName == null || fullName.trim().isEmpty()) {
            request.setAttribute("error", "Full Name and all details are required.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // 3. Handle Photo Upload
        String photoPath = null;
        try {
            Part filePart = request.getPart("profilePhoto");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = getFileName(filePart);
                String uploadSubDir = "uploads";
                String applicationPath = request.getServletContext().getRealPath("");
                String uploadFilePath = applicationPath + File.separator + uploadSubDir;

                File uploadDir = new File(uploadFilePath);
                if (!uploadDir.exists())
                    uploadDir.mkdirs();

                String newFileName = System.currentTimeMillis() + "_" + fileName;
                filePart.write(uploadFilePath + File.separator + newFileName);
                photoPath = uploadSubDir + "/" + newFileName;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        try {
            // 4. Register User
            int userId = userDAO.register(email, password);

            if (userId > 0) {
                Profile profile = new Profile();
                profile.setUserId(userId);
                profile.setFullName(fullName);
                profile.setGender(gender);

                if (dobString != null && !dobString.isEmpty()) {
                    try {
                        profile.setDob(Date.valueOf(dobString));
                    } catch (Exception e) {
                        System.err.println("Invalid DOB: " + dobString);
                    }
                }

                profile.setReligion(religion);
                profile.setCaste(caste);
                profile.setMotherTongue(motherTongue);
                profile.setCity(city);
                profile.setState(state);
                profile.setOccupation(occupation);
                profile.setEducation(education);
                profile.setPhoneNumber(getStringValue(request, "phoneNumber"));
                profile.setProfilePhoto(photoPath);
                profile.setAboutMe("Looking for a life partner.");

                if (profileDAO.saveProfile(profile)) {
                    response.sendRedirect(
                            "login.jsp?msg=" + URLEncoder.encode("Registration successful! Please login.", "UTF-8"));
                } else {
                    request.setAttribute("error", "Database error: Profile details could not be saved.");
                    request.getRequestDispatcher("register.jsp").forward(request, response);
                }
            } else {
                request.setAttribute("error", "Registration failed. This email might already exist.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error: " + e.getMessage());
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }

    private String getStringValue(HttpServletRequest request, String name) {
        try {
            // Try regular parameter first
            String val = request.getParameter(name);
            if (val != null)
                return val;

            // Fallback: Read from Part (Crucial for some servers on multipart forms)
            Part part = request.getPart(name);
            if (part == null)
                return null;

            try (BufferedReader reader = new BufferedReader(new InputStreamReader(part.getInputStream()))) {
                StringBuilder sb = new StringBuilder();
                String line;
                while ((line = reader.readLine()) != null) {
                    sb.append(line);
                }
                return sb.toString();
            }
        } catch (Exception e) {
            return null;
        }
    }

    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String token : contentDisp.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "profile.jpg";
    }
}
