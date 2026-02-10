package com.soulnest.dao;

import com.soulnest.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class InterestDAO {

    public String getInterestStatus(int user1, int user2) {
        String sql = "SELECT sender_id, status FROM interests WHERE (sender_id = ? AND receiver_id = ?) " +
                "OR (sender_id = ? AND receiver_id = ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, user1);
            stmt.setInt(2, user2);
            stmt.setInt(3, user2);
            stmt.setInt(4, user1);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                String status = rs.getString("status");
                int sender = rs.getInt("sender_id");
                if ("ACCEPTED".equals(status))
                    return "CONNECTED";
                if ("REJECTED".equals(status))
                    return "REJECTED";
                return (sender == user1) ? "SENT" : "RECEIVED";
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return "NONE";
    }

    public boolean sendInterest(int senderId, int receiverId) {
        // 1. Check if already exists
        String status = getInterestStatus(senderId, receiverId);
        if ("SENT".equals(status) || "CONNECTED".equals(status))
            return true;

        // 2. If I received an interest from them, mutual interest = ACCEPT
        if ("RECEIVED".equals(status)) {
            String sql = "UPDATE interests SET status = 'ACCEPTED' WHERE sender_id = ? AND receiver_id = ?";
            try (Connection conn = DBConnection.getConnection();
                    PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setInt(1, receiverId);
                stmt.setInt(2, senderId);
                return stmt.executeUpdate() > 0;
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        // 3. Otherwise, create new pending request
        String sql = "INSERT INTO interests (sender_id, receiver_id, status) VALUES (?, ?, 'PENDING')";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, senderId);
            stmt.setInt(2, receiverId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateInterestStatus(int interestId, String status) {
        String sql = "UPDATE interests SET status = ? WHERE interest_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, interestId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Map<String, Object>> getReceivedInterests(int userId) {
        List<Map<String, Object>> interests = new ArrayList<>();
        // Exclude people already connected (ACCEPTED)
        String sql = "SELECT i.*, p.full_name, p.gender, p.phone_number, u.email FROM interests i " +
                "JOIN profiles p ON i.sender_id = p.user_id " +
                "JOIN users u ON i.sender_id = u.user_id " +
                "WHERE i.receiver_id = ? AND i.status = 'PENDING' " +
                "AND i.sender_id NOT IN ( " +
                "    SELECT CASE WHEN sender_id = ? THEN receiver_id ELSE sender_id END " +
                "    FROM interests WHERE (sender_id = ? OR receiver_id = ?) AND status = 'ACCEPTED' " +
                ")";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            stmt.setInt(2, userId);
            stmt.setInt(3, userId);
            stmt.setInt(4, userId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("interest_id", rs.getInt("interest_id"));
                map.put("sender_id", rs.getInt("sender_id"));
                map.put("full_name", rs.getString("full_name"));
                map.put("status", rs.getString("status"));
                map.put("email", rs.getString("email"));
                map.put("phone_number", rs.getString("phone_number"));
                interests.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return interests;
    }

    public List<Map<String, Object>> getSentInterests(int userId) {
        List<Map<String, Object>> interests = new ArrayList<>();
        String sql = "SELECT i.*, p.full_name, p.gender, p.city FROM interests i " +
                "JOIN profiles p ON i.receiver_id = p.user_id " +
                "WHERE i.sender_id = ? AND i.status = 'PENDING'";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("interest_id", rs.getInt("interest_id"));
                map.put("receiver_id", rs.getInt("receiver_id"));
                map.put("full_name", rs.getString("full_name"));
                map.put("city", rs.getString("city"));
                map.put("status", rs.getString("status"));
                interests.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return interests;
    }

    public List<Map<String, Object>> getConnections(int userId) {
        List<Map<String, Object>> connections = new ArrayList<>();
        String sql = "SELECT i.*, p.full_name, p.gender, p.phone_number, u.email, " +
                "CASE WHEN i.sender_id = ? THEN i.receiver_id ELSE i.sender_id END as partner_id " +
                "FROM interests i " +
                "JOIN profiles p ON (CASE WHEN i.sender_id = ? THEN i.receiver_id ELSE i.sender_id END) = p.user_id " +
                "JOIN users u ON p.user_id = u.user_id " +
                "WHERE (i.sender_id = ? OR i.receiver_id = ?) AND i.status = 'ACCEPTED'";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            stmt.setInt(2, userId);
            stmt.setInt(3, userId);
            stmt.setInt(4, userId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("interest_id", rs.getInt("interest_id"));
                map.put("partner_id", rs.getInt("partner_id"));
                map.put("full_name", rs.getString("full_name"));
                map.put("email", rs.getString("email"));
                map.put("phone_number", rs.getString("phone_number"));
                map.put("status", rs.getString("status"));
                connections.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return connections;
    }
}
