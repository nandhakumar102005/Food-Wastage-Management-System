package com.foodwastage.dao;

import com.foodwastage.config.DBUtil;
import com.foodwastage.model.Notification;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class NotificationDAO {

    public void create(Notification notification) throws SQLException {
        String sql = "INSERT INTO notifications (user_id, message, timestamp, is_read) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, notification.getUserId());
            ps.setString(2, notification.getMessage());
            ps.setTimestamp(3, Timestamp.valueOf(notification.getCreatedAt()));
            ps.setBoolean(4, notification.isRead());
            ps.executeUpdate();
        }
    }

    public List<Notification> listUnreadByUser(int userId) throws SQLException {
        String sql = "SELECT * FROM notifications WHERE user_id = ? AND is_read = 0 ORDER BY timestamp DESC";
        List<Notification> notifications = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    notifications.add(mapRow(rs));
                }
            }
        }
        return notifications;
    }

    public void markAllReadByUser(int userId) throws SQLException {
        String sql = "UPDATE notifications SET is_read = 1 WHERE user_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.executeUpdate();
        }
    }

    private Notification mapRow(ResultSet rs) throws SQLException {
        Notification n = new Notification();
        n.setId(rs.getInt("id"));
        n.setUserId(rs.getInt("user_id"));
        n.setMessage(rs.getString("message"));
        Timestamp ts = rs.getTimestamp("timestamp");
        if (ts != null) {
            n.setCreatedAt(ts.toLocalDateTime());
        } else {
            n.setCreatedAt(LocalDateTime.now());
        }
        n.setRead(rs.getBoolean("is_read"));
        return n;
    }
}

