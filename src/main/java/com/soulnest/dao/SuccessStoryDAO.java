package com.soulnest.dao;

import com.soulnest.model.SuccessStory;
import com.soulnest.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SuccessStoryDAO {

    public boolean submitStory(SuccessStory story) {
        String sql = "INSERT INTO success_stories (user_id, partner_name, story_text, photo_path) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, story.getUserId());
            ps.setString(2, story.getPartnerName());
            ps.setString(3, story.getStoryText());
            ps.setString(4, story.getPhotoPath());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<SuccessStory> getAllStories(String status) {
        List<SuccessStory> stories = new ArrayList<>();
        String sql = "SELECT * FROM success_stories WHERE status = ? ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    stories.add(mapToStory(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return stories;
    }

    public boolean updateStoryStatus(int storyId, String status) {
        String sql = "UPDATE success_stories SET status = ? WHERE story_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, storyId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteStory(int storyId) {
        String sql = "DELETE FROM success_stories WHERE story_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, storyId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public int getPendingStoriesCount() {
        String sql = "SELECT COUNT(*) FROM success_stories WHERE status = 'PENDING'";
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

    private SuccessStory mapToStory(ResultSet rs) throws SQLException {
        SuccessStory s = new SuccessStory();
        s.setStoryId(rs.getInt("story_id"));
        s.setUserId(rs.getInt("user_id"));
        s.setPartnerName(rs.getString("partner_name"));
        s.setStoryText(rs.getString("story_text"));
        s.setPhotoPath(rs.getString("photo_path"));
        s.setStatus(rs.getString("status"));
        s.setCreatedAt(rs.getString("created_at"));
        return s;
    }
}
