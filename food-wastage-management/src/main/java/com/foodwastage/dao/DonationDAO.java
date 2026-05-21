package com.foodwastage.dao;

import com.foodwastage.config.DBUtil;
import com.foodwastage.model.Donation;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class DonationDAO {

    public void create(Donation donation) throws SQLException {
        String sql = "INSERT INTO donations (donor_id, food_type, quantity, expiry, status, city) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donation.getDonorId());
            ps.setString(2, donation.getFoodType());
            ps.setString(3, donation.getQuantity());
            ps.setTimestamp(4, Timestamp.valueOf(donation.getExpiry()));
            ps.setString(5, donation.getStatus());
            ps.setString(6, donation.getCity());
            ps.executeUpdate();
        }
    }

    public List<Donation> listAvailableByCity(String city) throws SQLException {
        // Simplified: return all AVAILABLE donations regardless of city, so NGOs always see them
        String sql = "SELECT * FROM donations WHERE status = 'AVAILABLE'";
        List<Donation> donations = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                donations.add(mapRow(rs));
            }
        }
        return donations;
    }

    public List<Donation> listAvailableAll() throws SQLException {
        String sql = "SELECT * FROM donations WHERE status = 'AVAILABLE'";
        List<Donation> donations = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                donations.add(mapRow(rs));
            }
        }
        return donations;
    }

    public List<Donation> listByDonor(int donorId) throws SQLException {
        String sql = "SELECT * FROM donations WHERE donor_id = ?";
        List<Donation> donations = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donorId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    donations.add(mapRow(rs));
                }
            }
        }
        return donations;
    }

    public void updateStatus(int donationId, String status) throws SQLException {
        String sql = "UPDATE donations SET status = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, donationId);
            ps.executeUpdate();
        }
    }

    public int countAll() throws SQLException {
        String sql = "SELECT COUNT(*) FROM donations";
        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public Donation findById(int id) throws SQLException {
        String sql = "SELECT * FROM donations WHERE id = ?";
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

    public List<Donation> listRecent(int limit) throws SQLException {
        String sql = "SELECT * FROM donations ORDER BY id DESC LIMIT ?";
        List<Donation> donations = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    donations.add(mapRow(rs));
                }
            }
        }
        return donations;
    }

    private Donation mapRow(ResultSet rs) throws SQLException {
        Donation donation = new Donation();
        donation.setId(rs.getInt("id"));
        donation.setDonorId(rs.getInt("donor_id"));
        donation.setFoodType(rs.getString("food_type"));
        donation.setQuantity(rs.getString("quantity"));
        Timestamp expiryTs = rs.getTimestamp("expiry");
        if (expiryTs != null) {
            donation.setExpiry(expiryTs.toLocalDateTime());
        } else {
            donation.setExpiry(LocalDateTime.now());
        }
        donation.setStatus(rs.getString("status"));
        donation.setCity(rs.getString("city"));
        return donation;
    }
}

