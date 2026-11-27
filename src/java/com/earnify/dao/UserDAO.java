/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.earnify.dao;

/**
 *
 * @author user
 */
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import com.earnify.model.User;

public class UserDAO {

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
         

    public User validateUser(String email, String password) {
        User user = null;
        String SELECT_USER_SQL = "SELECT userID, name, email, role, password FROM users WHERE email = ? AND password = ?";

        Connection connection = getConnection();

        if (connection == null) {
            System.out.println("❌ CONNECTION FAILED");
            return null;
        }

        try {
            PreparedStatement preparedStatement = connection.prepareStatement(SELECT_USER_SQL);

            preparedStatement.setString(1, email);
            preparedStatement.setString(2, password);

            ResultSet rs = preparedStatement.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setUserID(rs.getInt("userID"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setPassword(rs.getString("password"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return user;
    }

    public void insertUser(User user) throws SQLException {
        String INSERT_USERS_SQL = "INSERT INTO users (name, email, role, password) VALUES (?, ?, ?, ?);";
        String INSERT_RECRUITER_SQL = "INSERT INTO recruiter (userID, companyName, companyEmail) VALUES (?, ?, ?);";

        Connection connection = null;
        try {
            connection = getConnection();
            connection.setAutoCommit(false);

            PreparedStatement ps1 = connection.prepareStatement(INSERT_USERS_SQL, PreparedStatement.RETURN_GENERATED_KEYS);
            ps1.setString(1, user.getName());
            ps1.setString(2, user.getEmail());
            ps1.setString(3, user.getRole());
            ps1.setString(4, user.getPassword());
            ps1.executeUpdate();

            ResultSet rs = ps1.getGeneratedKeys();
            int newUserID = 0;
            if (rs.next()) {
                newUserID = rs.getInt(1);
            }

            if ("Recruiter".equalsIgnoreCase(user.getRole())) {
                PreparedStatement ps2 = connection.prepareStatement(INSERT_RECRUITER_SQL);
                ps2.setInt(1, newUserID);
                ps2.setString(2, user.getCompanyName());
                ps2.setString(3, "");
                ps2.executeUpdate();
            }

            connection.commit();
        } catch (SQLException e) {
            if (connection != null) {
                connection.rollback();
            }
            throw e;
        } finally {
            if (connection != null) {
                connection.close();
            }
        }
    }

    public List<User> selectAllUsers() throws SQLException {
        List<User> users = new ArrayList<>();
        String SELECT_ALL_USERS = "SELECT userID, name, email, role, password FROM users;";

        try (Connection connection = getConnection(); PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_USERS); ResultSet rs = preparedStatement.executeQuery()) {

            while (rs.next()) {
                User user = new User();
                user.setUserID(rs.getInt("userID"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setPassword(rs.getString("password"));

                users.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        }
        return users;
    }

    public boolean updateUser(User user) throws SQLException {
        String UPDATE_USER_SQL = "UPDATE users SET name = ?, email = ?, role = ? WHERE userID = ?;";
        boolean rowUpdated = false;

        try (Connection connection = getConnection(); PreparedStatement statement = connection.prepareStatement(UPDATE_USER_SQL)) {

            statement.setString(1, user.getName());
            statement.setString(2, user.getEmail());
            statement.setString(3, user.getRole());
            statement.setInt(4, user.getUserID());

            rowUpdated = statement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        }
        return rowUpdated;
    }

    public boolean deleteUser(int userID) throws SQLException {
        String DELETE_USER_SQL = "DELETE FROM users WHERE userID = ?;";
        boolean rowDeleted = false;

        try (Connection connection = getConnection(); PreparedStatement statement = connection.prepareStatement(DELETE_USER_SQL)) {

            statement.setInt(1, userID);
            rowDeleted = statement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        }
        return rowDeleted;
    }

    public String getStudentPhone(int userID) {
        String phone = "";
        String SQL = "SELECT phone FROM students WHERE userID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SQL)) {
            ps.setInt(1, userID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                phone = rs.getString("phone");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return phone;
    }

    public int countUsers() {
        String sql = "SELECT COUNT(*) FROM users";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public void loadRecruiterDetails(User user) {

        String sql = "SELECT companyName, companyEmail FROM recruiter WHERE userID = ?";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, user.getUserID());
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user.setCompanyName(rs.getString("companyName"));
                user.setCompanyEmail(rs.getString("companyEmail"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        String sql = "SELECT userID, name, email, role, phone, address, skills, companyName, companyEmail FROM users ORDER BY userID DESC";

        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User u = new User();
                u.setUserID(rs.getInt("userID"));
                u.setName(rs.getString("name"));
                u.setEmail(rs.getString("email"));
                u.setRole(rs.getString("role"));
                u.setPhone(rs.getString("phone"));
                u.setAddress(rs.getString("address"));
                u.setSkills(rs.getString("skills"));
                u.setCompanyName(rs.getString("companyName"));
                u.setCompanyEmail(rs.getString("companyEmail"));
                users.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return users;
    }

}