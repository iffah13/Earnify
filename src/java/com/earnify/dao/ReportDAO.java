/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
/**
 *
 * @author user
 */
package com.earnify.dao;

import com.earnify.model.Report;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReportDAO {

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
            }
            catch(SQLException ex){
                System.out.println(ex.getMessage());
            }
        }
        catch(ClassNotFoundException ex){
            System.out.println(ex.getMessage()+"Not found");
        }
        return conn;
    }    

    public boolean insertReport(Report report) {
        String SQL = "INSERT INTO reports (reportType, description, solutionStatus, studentID) VALUES (?, ?, ?, ?);";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SQL)) {
            ps.setString(1, report.getCategory());
            ps.setString(2, report.getDescription());
            ps.setString(3, report.getStatus());
            ps.setInt(4, report.getStudentID());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    public List<Report> getReportsByUserId(int userID) {
        List<Report> reports = new ArrayList<>();
        String SQL = "SELECT reportID, reportDate, reportType, description, solutionStatus, studentID, adminComment, adminID FROM reports WHERE studentID = ? ORDER BY reportID DESC;";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SQL)) {
            ps.setInt(1, userID);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    reports.add(mapRowToReport(rs));
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return reports;
    }

    public Report getReportById(int reportID) {
        String SQL = "SELECT reportID, reportDate, reportType, description, solutionStatus, studentID, adminComment, adminID FROM reports WHERE reportID = ?;";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SQL)) {
            ps.setInt(1, reportID);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRowToReport(rs);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    public boolean deleteReport(int reportID) {
        String sql = "DELETE FROM reports WHERE reportID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, reportID);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    public boolean updateReportStatusOnly(int reportID, String status, int adminID) {

        String SQL = "UPDATE reports SET solutionStatus = ?, adminID = ? WHERE reportID = ?;";

        try (Connection conn = getConnection(); 
             PreparedStatement ps = conn.prepareStatement(SQL)) {

            ps.setString(1, status);   
            ps.setInt(2, adminID);     
            ps.setInt(3, reportID);    

            return ps.executeUpdate() > 0;
        } catch (Exception e) { 
            e.printStackTrace(); 
            return false; 
        }
    }

    public List<Report> getAllReports() {
        List<Report> reports = new ArrayList<>();
        String SQL = "SELECT reportID, reportDate, reportType, description, solutionStatus, studentID, adminComment, adminID FROM reports ORDER BY reportID DESC;";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SQL); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                reports.add(mapRowToReport(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return reports;
    }

    public int getReportCount() {
        String sql = "SELECT COUNT(*) FROM reports";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    private Report mapRowToReport(ResultSet rs) throws SQLException {
        Report report = new Report();
        report.setReportID(rs.getInt("reportID"));
        report.setReportDate(rs.getString("reportDate"));
        report.setCategory(rs.getString("reportType"));
        report.setDescription(rs.getString("description"));
        report.setStatus(rs.getString("solutionStatus"));
        report.setStudentID(rs.getInt("studentID"));
        report.setAdminComment(rs.getString("adminComment"));
        report.setAdminID(rs.getInt("adminID"));
        return report;
    }
}