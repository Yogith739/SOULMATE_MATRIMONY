package com.soulnest.dao;

import com.soulnest.model.Profile;
import com.soulnest.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProfileDAO {

    public boolean saveProfile(Profile profile) {
        String sql = "INSERT INTO profiles (user_id, full_name, gender, dob, religion, caste, mother_tongue, education, occupation, city, state, country, profile_created_by, about_me, profile_photo, phone_number, rashi, nakshathra, hobbies, blood_group, is_verified, lifestyle, family_details, height, weight, annual_income) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) "
                + "ON DUPLICATE KEY UPDATE full_name=?, gender=?, dob=?, religion=?, caste=?, mother_tongue=?, education=?, occupation=?, city=?, state=?, about_me=?, profile_photo=?, phone_number=?, rashi=?, nakshathra=?, hobbies=?, blood_group=?, is_verified=?, lifestyle=?, family_details=?, height=?, weight=?, annual_income=?";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, profile.getUserId());
            stmt.setString(2, profile.getFullName());
            stmt.setString(3, profile.getGender());
            stmt.setDate(4, profile.getDob());
            stmt.setString(5, profile.getReligion());
            stmt.setString(6, profile.getCaste());
            stmt.setString(7, profile.getMotherTongue());
            stmt.setString(8, profile.getEducation());
            stmt.setString(9, profile.getOccupation());
            stmt.setString(10, profile.getCity());
            stmt.setString(11, profile.getState());
            stmt.setString(12, profile.getCountry() != null ? profile.getCountry() : "India");
            stmt.setString(13, profile.getProfileCreatedBy() != null ? profile.getProfileCreatedBy() : "Self");
            stmt.setString(14, profile.getAboutMe());
            stmt.setString(15, profile.getProfilePhoto());
            stmt.setString(16, profile.getPhoneNumber());
            stmt.setString(17, profile.getRashi());
            stmt.setString(18, profile.getNakshathra());
            stmt.setString(19, profile.getHobbies());
            stmt.setString(20, profile.getBloodGroup());
            stmt.setBoolean(21, profile.isVerified());
            stmt.setString(22, profile.getLifestyle());
            stmt.setString(23, profile.getFamilyDetails());
            stmt.setString(24, profile.getHeight());
            stmt.setString(25, profile.getWeight());
            stmt.setString(26, profile.getAnnualIncome());

            // UPDATE
            stmt.setString(27, profile.getFullName());
            stmt.setString(28, profile.getGender());
            stmt.setDate(29, profile.getDob());
            stmt.setString(30, profile.getReligion());
            stmt.setString(31, profile.getCaste());
            stmt.setString(32, profile.getMotherTongue());
            stmt.setString(33, profile.getEducation());
            stmt.setString(34, profile.getOccupation());
            stmt.setString(35, profile.getCity());
            stmt.setString(36, profile.getState());
            stmt.setString(37, profile.getAboutMe());
            stmt.setString(38, profile.getProfilePhoto());
            stmt.setString(39, profile.getPhoneNumber());
            stmt.setString(40, profile.getRashi());
            stmt.setString(41, profile.getNakshathra());
            stmt.setString(42, profile.getHobbies());
            stmt.setString(43, profile.getBloodGroup());
            stmt.setBoolean(44, profile.isVerified());
            stmt.setString(45, profile.getLifestyle());
            stmt.setString(46, profile.getFamilyDetails());
            stmt.setString(47, profile.getHeight());
            stmt.setString(48, profile.getWeight());
            stmt.setString(49, profile.getAnnualIncome());

            int rows = stmt.executeUpdate();
            return rows >= 0;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("Database error: " + e.getMessage());
        }
    }

    public boolean updateProfile(Profile profile) {
        return saveProfile(profile);
    }

    public boolean toggleVerification(int userId, boolean status) {
        String sql = "UPDATE profiles SET is_verified = ? WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setBoolean(1, status);
            stmt.setInt(2, userId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Profile getProfileByUserId(int userId) {
        String sql = "SELECT * FROM profiles WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToProfile(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error fetching profile for ID " + userId + ": " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public List<Profile> searchProfiles(String gender, String religion, String caste, String city, int minAge,
            int maxAge) {
        return searchProfiles(gender, religion, caste, city, minAge, maxAge, -1);
    }

    public List<Profile> searchProfiles(String gender, String religion, String caste, String city, int minAge,
            int maxAge, int excludeUserId) {
        List<Profile> profiles = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM profiles WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (gender != null && !gender.isEmpty()) {
            sql.append(" AND (UPPER(gender) = UPPER(?) OR gender LIKE ?)");
            params.add(gender.trim());
            params.add(gender.trim() + "%");
        }
        if (religion != null && !religion.isEmpty()) {
            sql.append(" AND religion = ?");
            params.add(religion);
        }
        if (caste != null && !caste.isEmpty()) {
            sql.append(" AND caste = ?");
            params.add(caste);
        }
        if (city != null && !city.isEmpty()) {
            sql.append(" AND city = ?");
            params.add(city);
        }

        if (minAge > 0) {
            sql.append(" AND TIMESTAMPDIFF(YEAR, dob, CURDATE()) >= ?");
            params.add(minAge);
        }
        if (maxAge > 0) {
            sql.append(" AND TIMESTAMPDIFF(YEAR, dob, CURDATE()) <= ?");
            params.add(maxAge);
        }

        if (excludeUserId > 0) {
            sql.append(" AND user_id != ?");
            params.add(excludeUserId);
        }

        sql.append(" ORDER BY profile_id DESC LIMIT 40");

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                stmt.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    profiles.add(mapResultSetToProfile(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Database Error in searchProfiles: " + e.getMessage());
            e.printStackTrace();
        }
        return profiles;
    }

    public List<Profile> getAllProfiles() {
        List<Profile> profiles = new ArrayList<>();
        String sql = "SELECT * FROM profiles ORDER BY profile_id DESC";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                profiles.add(mapResultSetToProfile(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return profiles;
    }

    public int getActiveProfilesCount() {
        String sql = "SELECT COUNT(*) FROM profiles p JOIN users u ON p.user_id = u.user_id WHERE u.status = 'ACTIVE'";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next())
                return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Profile mapResultSetToProfile(ResultSet rs) throws SQLException {
        Profile p = new Profile();
        p.setProfileId(rs.getInt("profile_id"));
        p.setUserId(rs.getInt("user_id"));
        p.setFullName(rs.getString("full_name"));
        p.setGender(rs.getString("gender"));
        p.setDob(rs.getDate("dob"));
        p.setReligion(rs.getString("religion"));
        p.setCaste(rs.getString("caste"));
        p.setMotherTongue(rs.getString("mother_tongue"));
        p.setEducation(rs.getString("education"));
        p.setOccupation(rs.getString("occupation"));
        p.setCity(rs.getString("city"));
        p.setState(rs.getString("state"));
        p.setCountry(rs.getString("country"));
        p.setProfileCreatedBy(rs.getString("profile_created_by"));
        p.setAboutMe(rs.getString("about_me"));
        p.setProfilePhoto(rs.getString("profile_photo"));
        p.setPhoneNumber(rs.getString("phone_number"));
        try {
            p.setRashi(rs.getString("rashi"));
        } catch (Exception e) {
        }
        try {
            p.setNakshathra(rs.getString("nakshathra"));
        } catch (Exception e) {
        }
        try {
            p.setHobbies(rs.getString("hobbies"));
        } catch (Exception e) {
        }
        try {
            p.setBloodGroup(rs.getString("blood_group"));
        } catch (Exception e) {
        }
        try {
            p.setLifestyle(rs.getString("lifestyle"));
        } catch (Exception e) {
        }
        try {
            p.setFamilyDetails(rs.getString("family_details"));
        } catch (Exception e) {
        }
        try {
            p.setVerified(rs.getBoolean("is_verified"));
        } catch (Exception e) {
        }
        try {
            p.setHeight(rs.getString("height"));
        } catch (Exception e) {
        }
        try {
            p.setWeight(rs.getString("weight"));
        } catch (Exception e) {
        }
        try {
            p.setAnnualIncome(rs.getString("annual_income"));
        } catch (Exception e) {
        }
        return p;
    }
}
