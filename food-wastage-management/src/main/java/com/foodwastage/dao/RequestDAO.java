package com.foodwastage.dao;

import com.foodwastage.config.DBUtil;
import com.foodwastage.model.Request;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class RequestDAO {

    public void create(Request request) throws SQLException {
        String sql = "INSERT INTO requests (ngo_id, donation_id, status, created_at) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, request.getNgoId());
            ps.setInt(2, request.getDonationId());
            ps.setString(3, request.getStatus());
            ps.setTimestamp(4, Timestamp.valueOf(request.getCreatedAt()));
            ps.executeUpdate();
        }
    }

    public List<Request> listByNgo(int ngoId) throws SQLException {
        String sql = "SELECT * FROM requests WHERE ngo_id = ?";
        List<Request> requests = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, ngoId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    requests.add(mapRow(rs));
                }
            }
        }
        return requests;
    }

    public List<Request> listByDonor(int donorId) throws SQLException {
        String sql = "SELECT r.* FROM requests r JOIN donations d ON r.donation_id = d.id WHERE d.donor_id = ? ORDER BY r.created_at DESC";
        List<Request> requests = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donorId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    requests.add(mapRow(rs));
                }
            }
        }
        return requests;
    }

    public void updateStatus(int requestId, String status) throws SQLException {
        String sql = "UPDATE requests SET status = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, requestId);
            ps.executeUpdate();
        }
    }

    public int countAll() throws SQLException {
        String sql = "SELECT COUNT(*) FROM requests";
        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public Request findById(int id) throws SQLException {
        String sql = "SELECT * FROM requests WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        }
        return null;
    }

    public List<Request> listRecent(int limit) throws SQLException {
        String sql = "SELECT * FROM requests ORDER BY id DESC LIMIT ?";
        List<Request> requests = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    requests.add(mapRow(rs));
                }
            }
        }
        return requests;
    }

    private Request mapRow(ResultSet rs) throws SQLException {
        Request request = new Request();
        request.setId(rs.getInt("id"));
        request.setNgoId(rs.getInt("ngo_id"));
        request.setDonationId(rs.getInt("donation_id"));
        request.setStatus(rs.getString("status"));
        
        Timestamp ts = rs.getTimestamp("created_at");
        if (ts != null) {
            request.setCreatedAt(ts.toLocalDateTime());
        } else {
            request.setCreatedAt(LocalDateTime.now());
        }
        return request;
    }
}

