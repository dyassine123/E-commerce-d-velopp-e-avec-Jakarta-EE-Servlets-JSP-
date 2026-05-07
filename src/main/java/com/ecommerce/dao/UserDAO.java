package com.ecommerce.dao;



import com.ecommerce.model.User;
import com.ecommerce.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt; // NEW
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    // Login Logic
    public User validate(String username, String password) {
        User user = null;
        try (Connection con = DBConnection.getConnection()) {
            // Updated SQL: Fetch by username only
            String sql = "SELECT * FROM users WHERE username=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String storedHash = rs.getString("password");
                // Check if candidate password matches stored hash
                if (BCrypt.checkpw(password, storedHash)) {
                    user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setEmail(rs.getString("email"));
                    user.setRole(rs.getString("role"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    public boolean register(User user) {
        boolean status = false;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO users (username, password, email, role) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, user.getUsername());
            
            // Hash the password before saving
            String hashed = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
            ps.setString(2, hashed);
            
            ps.setString(3, user.getEmail());
            ps.setString(4, "client"); // Default role for signup

            int rows = ps.executeUpdate();
            if (rows > 0) status = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public boolean updateUser(User user) {
        boolean status = false;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE users SET username=?, email=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setInt(3, user.getId());

            int rows = ps.executeUpdate();
            if (rows > 0) status = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public boolean updatePassword(int userId, String newPassword) {
        boolean status = false;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE users SET password=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            
            String hashed = BCrypt.hashpw(newPassword, BCrypt.gensalt());
            ps.setString(1, hashed);
            ps.setInt(2, userId);

            int rows = ps.executeUpdate();
            if (rows > 0) status = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public boolean checkPassword(int userId, String oldPassword) {
        boolean status = false;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT password FROM users WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String storedHash = rs.getString("password");
                if (BCrypt.checkpw(oldPassword, storedHash)) {
                    status = true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
}
