package com.soulnest.controller;

import com.soulnest.dao.ProfileDAO;
import com.soulnest.model.Profile;
import com.soulnest.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/update-profile")
public class UpdateProfileServlet extends HttpServlet {
    private ProfileDAO profileDAO = new ProfileDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            Profile profile = new Profile();
            profile.setUserId(user.getUserId());
            profile.setFullName(request.getParameter("fullName"));
            profile.setGender(request.getParameter("gender"));

            String dobStr = request.getParameter("dob");
            if (dobStr != null && !dobStr.isEmpty()) {
                profile.setDob(Date.valueOf(dobStr));
            }

            profile.setReligion(request.getParameter("religion"));
            profile.setCaste(request.getParameter("caste"));
            profile.setCity(request.getParameter("city"));
            profile.setState(request.getParameter("state"));
            profile.setEducation(request.getParameter("education"));
            profile.setOccupation(request.getParameter("occupation"));
            profile.setAboutMe(request.getParameter("aboutMe"));
            profile.setProfileCreatedBy(request.getParameter("profileCreatedBy"));
            profile.setMotherTongue(request.getParameter("motherTongue"));
            profile.setPhoneNumber(request.getParameter("phoneNumber"));
            profile.setRashi(request.getParameter("rashi"));
            profile.setNakshathra(request.getParameter("nakshathra"));
            profile.setHobbies(request.getParameter("hobbies"));
            profile.setBloodGroup(request.getParameter("bloodGroup"));
            profile.setLifestyle(request.getParameter("lifestyle"));
            profile.setFamilyDetails(request.getParameter("familyDetails"));
            profile.setCountry("India");

            if (profileDAO.updateProfile(profile)) {
                response.sendRedirect(
                        request.getContextPath() + "/user/dashboard.jsp?msg=Profile updated successfully!");
            } else {
                request.setAttribute("error", "Database update failed. Please check your information.");
                request.getRequestDispatcher("/user/profile.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("/user/profile.jsp").forward(request, response);
        }
    }
}
