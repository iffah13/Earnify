/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.earnify.dao;

/**
 *
 * @author user
 */
import com.earnify.model.User;
import java.sql.*;

public class StudentDAO {

    private static final String URL = "jdbc:mysql://localhost:3307/earnify_db?useSSL=false&serverTimezone=UTC";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "";
    private static final String DRIVERNAME = "com.mysql.cj.jdbc.Driver";
    private static Connection conn;

    protected Connection getConnection() {
        Connection connection = null;
        try {
            Class.forName(DRIVERNAME);
            try {
                conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            } catch (SQLException ex) {
                System.out.println(ex.getMessage());
            }
        } catch (ClassNotFoundException ex) {
            System.out.println(ex.getMessage() + "Not found");
        }
        return conn;
    }

    public void loadStudentDetails(User user) {
        String sql = "SELECT phone, address, skills FROM student WHERE userID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, user.getUserID());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                user.setPhone(rs.getString("phone"));
                user.setAddress(rs.getString("address"));
                user.setSkills(rs.getString("skills"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public boolean updateStudentProfile(int userID, String name, String email, String phone, String address, String skills) {
        String sqlUser = "UPDATE users SET name = ?, email = ? WHERE userID = ?";
        String sqlStudent = "UPDATE student SET phone = ?, address = ?, skills = ? WHERE userID = ?";

        try (Connection conn = getConnection()) {
            conn.setAutoCommit(false); // Memulakan transaction

            try (PreparedStatement ps1 = conn.prepareStatement(sqlUser)) {
                ps1.setString(1, name);
                ps1.setString(2, email);
                ps1.setInt(3, userID);
                ps1.executeUpdate();
            }

            try (PreparedStatement ps2 = conn.prepareStatement(sqlStudent)) {
                ps2.setString(1, phone);
                ps2.setString(2, address);
                ps2.setString(3, skills);
                ps2.setInt(4, userID);
                ps2.executeUpdate();
            }

            conn.commit(); // Simpan kedua-dua perubahan
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
