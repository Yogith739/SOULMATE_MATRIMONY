package com.soulnest.dao;

import com.soulnest.model.Photo;
import com.soulnest.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

public class PhotoDAO {

    public boolean uploadPhoto(int userId, String photoPath, boolean isProfilePhoto) {
        String sql = "INSERT INTO photos (user_id, photo_path, is_profile_photo, status) VALUES (?, ?, ?, 'PENDING')";
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                // 1. If it's a profile photo, reset others first
                if (isProfilePhoto) {
                    String resetOthersSql = "UPDATE photos SET is_profile_photo = FALSE WHERE user_id = ?";
                    try (PreparedStatement stmt = conn.prepareStatement(resetOthersSql)) {
                        stmt.setInt(1, userId);
                        stmt.executeUpdate();
                    }
                }

                // 2. Insert into photos table
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setInt(1, userId);
                    stmt.setString(2, photoPath);
                    stmt.setBoolean(3, isProfilePhoto);
                    stmt.executeUpdate();
                }

                conn.commit();
                return true;
            } catch (SQLException e) {
                conn.rollback();
                e.printStackTrace();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Map<String, Object>> getPendingPhotos() {
        List<Map<String, Object>> photos = new ArrayList<>();
        String sql = "SELECT p.*, COALESCE(pr.full_name, 'Unknown User') as full_name FROM photos p LEFT JOIN profiles pr ON p.user_id = pr.user_id WHERE p.status = 'PENDING'";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("photo_id", rs.getInt("photo_id"));
                map.put("user_id", rs.getInt("user_id"));
                map.put("photo_path", rs.getString("photo_path"));
                map.put("full_name", rs.getString("full_name"));
                photos.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return photos;
    }

    public List<Map<String, Object>> getUserPhotos(int userId) {
        List<Map<String, Object>> photos = new ArrayList<>();
        String sql = "SELECT * FROM photos WHERE user_id = ? ORDER BY photo_id DESC";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> map = new HashMap<>();
                    map.put("photo_id", rs.getInt("photo_id"));
                    map.put("photo_path", rs.getString("photo_path"));
                    map.put("is_profile_photo", rs.getBoolean("is_profile_photo"));
                    map.put("status", rs.getString("status"));
                    photos.add(map);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return photos;
    }

    public boolean updatePhotoStatus(int photoId, String status) {
        String sql = "UPDATE photos SET status = ? WHERE photo_id = ?";
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, status);
                    stmt.setInt(2, photoId);
                    stmt.executeUpdate();
                }

                // If APPROVED and it's a profile photo, update profiles table
                if ("APPROVED".equals(status)) {
                    String checkSql = "SELECT user_id, photo_path, is_profile_photo FROM photos WHERE photo_id = ?";
                    try (PreparedStatement stmt = conn.prepareStatement(checkSql)) {
                        stmt.setInt(1, photoId);
                        try (ResultSet rs = stmt.executeQuery()) {
                            if (rs.next() && rs.getBoolean("is_profile_photo")) {
                                String updateProfileSql = "UPDATE profiles SET profile_photo = ? WHERE user_id = ?";
                                try (PreparedStatement stmt2 = conn.prepareStatement(updateProfileSql)) {
                                    stmt2.setString(1, rs.getString("photo_path"));
                                    stmt2.setInt(2, rs.getInt("user_id"));
                                    stmt2.executeUpdate();
                                }
                            }
                        }
                    }
                }
                conn.commit();
                return true;
            } catch (SQLException e) {
                conn.rollback();
                e.printStackTrace();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Photo> getPhotosByUserId(int userId) {
        List<Photo> photos = new ArrayList<>();
        String sql = "SELECT * FROM photos WHERE user_id = ? ORDER BY photo_id DESC";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    photos.add(new Photo(
                            rs.getInt("photo_id"),
                            rs.getInt("user_id"),
                            rs.getString("photo_path"),
                            rs.getBoolean("is_profile_photo"),
                            rs.getString("status")));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return photos;
    }

    public boolean deletePhoto(int photoId, int userId) {
        String sql = "DELETE FROM photos WHERE photo_id = ? AND user_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, photoId);
            stmt.setInt(2, userId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
