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
import com.earnify.model.Job;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RecruiterDAO {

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

    public int getTotalJobsByRecruiter(int recruiterID) {
        String SQL = "SELECT COUNT(*) FROM jobs WHERE recruiterID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SQL)) {
            ps.setInt(1, recruiterID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getTotalApplicationsByRecruiter(int recruiterID) {
        String SQL = "SELECT COUNT(*) FROM job_applications ja JOIN jobs j ON ja.jobID = j.jobID WHERE j.recruiterID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SQL)) {
            ps.setInt(1, recruiterID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public List<Job> getJobsByRecruiter(int recruiterID) {
        List<Job> list = new ArrayList<>();
        String SQL = "SELECT jobID, title, location, postedDate, status FROM jobs WHERE recruiterID = ? ORDER BY jobID DESC";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SQL)) {
            ps.setInt(1, recruiterID);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Job job = new Job();
                job.setJobID(rs.getInt("jobID"));
                job.setTitle(rs.getString("title"));
                // 2. Set location
                job.setLocation(rs.getString("location"));
                job.setDatePosted(rs.getString("postedDate"));
                job.setStatus(rs.getString("status"));
                list.add(job);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public int getPendingApplicationsCount(int recruiterID) {
        String sql = "SELECT COUNT(*) FROM job_applications ja JOIN jobs j ON ja.jobID = j.jobID WHERE j.recruiterID = ? AND ja.status = 'PENDING'";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, recruiterID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) { 
            e.printStackTrace();
        }
        return 0;
    }

    public int getReportCount(int recruiterID) {
 
        String sql = "SELECT COUNT(*) FROM reports r JOIN jobs j ON r.jobID = j.jobID WHERE j.recruiterID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, recruiterID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) { 
            e.printStackTrace();
        }
        return 0;
    }

    public boolean addJob(Job job) {
    
        String sql = "INSERT INTO jobs (recruiterID, title, location, department, salary, description, postedDate, status) VALUES (?, ?, ?, ?, ?, ?, CURDATE(), 'Open')";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            // Mesti ikut turutan '?' dalam SQL di atas
            ps.setInt(1, job.getRecruiterID());     // 1
            ps.setString(2, job.getTitle());        // 2
            ps.setString(3, job.getLocation());     // 3
            ps.setString(4, job.getDepartment());   // 4
            ps.setString(5, job.getSalary());       // 5
            ps.setString(6, job.getDescription());  // 6

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public void deleteJob(int jobID) {
        String sql = "DELETE FROM jobs WHERE jobID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, jobID);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public boolean updateJob(Job job) {
        
        String sql = "UPDATE jobs SET title = ?, location = ?, department = ?, description = ?, salary = ? WHERE jobID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, job.getTitle());
            ps.setString(2, job.getLocation());
            ps.setString(3, job.getDepartment()); 
            ps.setString(4, job.getDescription());
            ps.setString(5, job.getSalary());
            ps.setInt(6, job.getJobID());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public Job getJobById(int jobID) {
        String sql = "SELECT * FROM jobs WHERE jobID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, jobID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Job job = new Job();
                job.setJobID(rs.getInt("jobID"));
                job.setTitle(rs.getString("title"));
                job.setLocation(rs.getString("location"));
                job.setDepartment(rs.getString("department"));
                job.setSalary(rs.getString("salary"));
                job.setDescription(rs.getString("description"));
                job.setDatePosted(rs.getString("postedDate"));
                job.setStatus(rs.getString("status"));
                return job;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Application> getApplicationsByJob(int jobID) {
        List<Application> list = new ArrayList<>();
        String sql = "SELECT ja.*, u.name, u.email FROM job_applications ja "
                + "JOIN users u ON ja.studentID = u.userID WHERE ja.jobID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, jobID);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Application app = new Application();
                app.setApplicationID(rs.getInt("applicationID"));
                app.setStatus(rs.getString("status"));
                list.add(app);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateRecruiterProfile(int userId, String companyName, String companyEmail) {

        String sql = "UPDATE recruiter SET companyName = ?, companyEmail = ? WHERE userID = ?";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, companyName);
            ps.setString(2, companyEmail);
            ps.setInt(3, userId);

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }   

    public boolean updateJobStatus(int jobID, String status) {

        String sql = "UPDATE jobs SET status = ? WHERE jobID = ?";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status); 
            ps.setInt(2, jobID);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;

    }
}