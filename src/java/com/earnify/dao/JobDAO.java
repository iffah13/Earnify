/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.earnify.dao;

/**
 *
 * @author user
 */
import com.earnify.model.Job;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class JobDAO {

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

    public boolean insertJob(Job job) {
        String SQL = "INSERT INTO jobs (title,  location, department,  salary, description, status, recruiterID) VALUES (?, ?, ?, ?, ?, ?, ?, 'OPEN', ?);";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SQL)) {
            ps.setString(1, job.getTitle());
            ps.setString(2, job.getCompanyName());
            ps.setString(3, job.getLocation());
            ps.setString(4, job.getDepartment());
            ps.setString(5, job.getJobType());
            ps.setString(6, job.getSalary());
            ps.setString(7, job.getDescription());
            ps.setInt(8, job.getRecruiterID());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Job> selectAllOpenJobs() {
        List<Job> jobs = new ArrayList<>();
        String sql = "SELECT * FROM jobs WHERE status = 'OPEN'";

        try (
                Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                jobs.add(mapRowToJob(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return jobs;
    }

    public Job getJobById(int jobId) {
        String SQL = "SELECT * FROM jobs WHERE jobID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SQL)) {
            ps.setInt(1, jobId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapRowToJob(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Job> getAllJobs(String searchQuery) {
        List<Job> jobs = new ArrayList<>();
        String sql;
        boolean hasQuery = (searchQuery != null && !searchQuery.isEmpty());

        if (hasQuery) {
            sql = "SELECT * FROM jobs WHERE title LIKE ? OR companyName LIKE ? ORDER BY jobID DESC";
        } else {
            sql = "SELECT * FROM jobs ORDER BY jobID DESC";
        }

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            if (hasQuery) {
                ps.setString(1, "%" + searchQuery + "%");
                ps.setString(2, "%" + searchQuery + "%");
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                jobs.add(mapRowToJob(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return jobs;
    }

    public int countJobs() {
        String sql = "SELECT COUNT(*) FROM jobs";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean deleteJob(int jobID) {
        String sql = "DELETE FROM jobs WHERE jobID = ?";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, jobID);
            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private Job mapRowToJob(ResultSet rs) throws SQLException {
        Job job = new Job();
        job.setJobID(rs.getInt("jobID"));
        job.setTitle(rs.getString("title")); // Pastikan field ini ada dalam DB
        job.setLocation(rs.getString("location"));
        job.setDepartment(rs.getString("department"));
        job.setSalary(rs.getString("salary"));
        job.setDescription(rs.getString("description"));
        job.setStatus(rs.getString("status"));
        job.setRecruiterID(rs.getInt("recruiterID"));
        return job;
    }
}