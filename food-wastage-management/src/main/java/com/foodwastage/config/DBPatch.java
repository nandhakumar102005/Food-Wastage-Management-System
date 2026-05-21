package com.foodwastage.config;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class DBPatch {
    public static void main(String[] args) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "ALTER TABLE requests ADD COLUMN proof_image LONGTEXT";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.executeUpdate();
                System.out.println("Successfully added proof_image column to requests table.");
            }
        } catch (Exception e) {
            System.err.println("Error running patch: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
