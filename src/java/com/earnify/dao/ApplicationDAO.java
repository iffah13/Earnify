/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.earnify.dao;

/**
 *
 * @author user
 */
import com.earnify.model.Application;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ApplicationDAO {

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

    public boolean applyForJob(int jobId, int studentId) {

        String sql = "INSERT INTO job_applications (jobID, studentID, status) VALUES (?, ?, 'PENDING')";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, jobId);
            ps.setInt(2, studentId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Application> getApplicationsByJob(int jobID) {
        List<Application> list = new ArrayList<>();
        String sql = "SELECT ja.*, u.name as studentName, u.email as studentEmail "
                + "FROM job_applications ja "
                + "JOIN users u ON ja.studentID = u.userID "
                + "WHERE ja.jobID = ?";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, jobID);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Application app = new Application();
                app.setApplicationID(rs.getInt("applicationID"));
                app.setJobID(rs.getInt("jobID"));
                app.setStudentName(rs.getString("studentName"));
                app.setStudentEmail(rs.getString("studentEmail"));
                app.setApplyDate(rs.getString("applyDate"));
                app.setStatus(rs.getString("status"));
                list.add(app);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Application> getApplicationsByRecruiter(int recruiterId) {
        List<Application> list = new ArrayList<>();
        String sql = "SELECT a.*, j.title FROM applications a "
                + "JOIN jobs j ON a.jobID = j.jobID "
                + "WHERE j.recruiterID = ?";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, recruiterId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Application app = new Application();
                app.setApplicationID(rs.getInt("applicationID"));
                app.setJobID(rs.getInt("jobID"));
                app.setStudentID(rs.getInt("studentID"));
                app.setStatus(rs.getString("status"));

                list.add(app);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean updateApplicationStatus(int appID, String status) {
        String sql = "UPDATE job_applications SET status = ? WHERE applicationID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, appID);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Application> selectAllApplications() {
        List<Application> list = new ArrayList<>();
        String sql = "SELECT ja.*, u.name, u.email FROM job_applications ja "
                + "JOIN users u ON ja.studentID = u.userID";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Application app = new Application();
                app.setApplicationID(rs.getInt("applicationID"));
                app.setJobID(rs.getInt("jobID"));
                app.setStudentID(rs.getInt("studentID"));
                app.setApplyDate(rs.getString("applyDate"));
                app.setStatus(rs.getString("status"));
                app.setStudentName(rs.getString("name"));
                app.setStudentEmail(rs.getString("email"));
                list.add(app);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Application> getApplicationsByStudent(int studentID) {

        List<Application> list = new ArrayList<>();

        String sql
                = "SELECT ja.*, j.title "
                + "FROM job_applications ja "
                + "JOIN jobs j ON ja.jobID = j.jobID "
                + "WHERE ja.studentID = ?";

        try (
                Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, studentID);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Application app = new Application();

                app.setApplicationID(rs.getInt("applicationID"));
                app.setJobID(rs.getInt("jobID"));
                app.setApplyDate(rs.getString("applyDate"));
                app.setStatus(rs.getString("status"));
                app.setJobTitle(rs.getString("title"));

                list.add(app);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public int countByStudent(int studentId) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM job_applications WHERE studentID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }

    public int countByStudentAndStatus(int studentId, String status) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM job_applications WHERE studentID = ? AND status = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ps.setString(2, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }

}