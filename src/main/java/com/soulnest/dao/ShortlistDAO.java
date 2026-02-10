package com.soulnest.dao;

import com.soulnest.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ShortlistDAO {

    public boolean addToShortlist(int userId, int shortlistedUserId) {
        String sql = "INSERT IGNORE INTO shortlists (user_id, shortlisted_user_id) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, shortlistedUserId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean removeFromShortlist(int userId, int shortlistedUserId) {
        String sql = "DELETE FROM shortlists WHERE user_id = ? AND shortlisted_user_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, shortlistedUserId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean isShortlisted(int userId, int shortlistedUserId) {
        String sql = "SELECT 1 FROM shortlists WHERE user_id = ? AND shortlisted_user_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, shortlistedUserId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Integer> getShortlistedUserIds(int userId) {
        List<Integer> ids = new ArrayList<>();
        String sql = "SELECT shortlisted_user_id FROM shortlists WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ids.add(rs.getInt("shortlisted_user_id"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return ids;
    }
}
