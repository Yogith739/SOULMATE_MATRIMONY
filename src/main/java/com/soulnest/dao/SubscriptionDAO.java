package com.soulnest.dao;

import com.soulnest.model.Subscription;
import com.soulnest.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SubscriptionDAO {

    public boolean addSubscription(Subscription sub) {
        String sql = "INSERT INTO subscriptions (user_id, plan_name, amount, start_date, expiry_date, status) VALUES (?, ?, ?, ?, ?, ?)";
        System.out.println("Attempting to insert subscription: ");
        System.out.println("User ID: " + sub.getUserId());
        System.out.println("Plan: " + sub.getPlanName());
        System.out.println("Amount: " + sub.getAmount());
        System.out.println("Start Date: " + sub.getStartDate());
        System.out.println("Expiry Date: " + sub.getExpiryDate());
        System.out.println("Status: " + sub.getStatus());

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, sub.getUserId());
            stmt.setString(2, sub.getPlanName());
            stmt.setDouble(3, sub.getAmount());
            stmt.setDate(4, sub.getStartDate());
            stmt.setDate(5, sub.getExpiryDate());
            stmt.setString(6, sub.getStatus());

            int rowsAffected = stmt.executeUpdate();
            System.out.println("Subscription insert - Rows affected: " + rowsAffected);
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("ERROR in addSubscription:");
            System.err.println("SQL State: " + e.getSQLState());
            System.err.println("Error Code: " + e.getErrorCode());
            System.err.println("Message: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    public Subscription getActiveSubscription(int userId) {
        String sql = "SELECT * FROM subscriptions WHERE user_id = ? AND status = 'ACTIVE' AND expiry_date >= CURDATE() ORDER BY subscription_id DESC LIMIT 1";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Subscription sub = new Subscription();
                    sub.setSubscriptionId(rs.getInt("subscription_id"));
                    sub.setUserId(rs.getInt("user_id"));
                    sub.setPlanName(rs.getString("plan_name"));
                    sub.setAmount(rs.getDouble("amount"));
                    sub.setStartDate(rs.getDate("start_date"));
                    sub.setExpiryDate(rs.getDate("expiry_date"));
                    sub.setStatus(rs.getString("status"));
                    sub.setCreatedAt(rs.getTimestamp("created_at"));
                    return sub;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public double getTotalRevenue() {
        String sql = "SELECT SUM(amount) FROM subscriptions";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public List<Subscription> getAllSubscriptions() {
        List<Subscription> subs = new ArrayList<>();
        String sql = "SELECT * FROM subscriptions ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Subscription sub = new Subscription();
                sub.setSubscriptionId(rs.getInt("subscription_id"));
                sub.setUserId(rs.getInt("user_id"));
                sub.setPlanName(rs.getString("plan_name"));
                sub.setAmount(rs.getDouble("amount"));
                sub.setStartDate(rs.getDate("start_date"));
                sub.setExpiryDate(rs.getDate("expiry_date"));
                sub.setStatus(rs.getString("status"));
                sub.setCreatedAt(rs.getTimestamp("created_at"));
                subs.add(sub);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return subs;
    }
}
