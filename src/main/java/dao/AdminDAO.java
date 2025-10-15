 package dao;

import model.Admin;
import util.DBConnection;
import java.sql.*;

public class AdminDAO {
    
    public Admin authenticate(String username, String password) {
        Admin admin = null;
        String sql = "SELECT * FROM admin WHERE username = ? AND password = ?";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement stmt = con.prepareStatement(sql)) {
            
            stmt.setString(1, username);
            stmt.setString(2, password);
            
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                admin = new Admin();
                admin.setId(rs.getInt("id"));
                admin.setUsername(rs.getString("username"));
                admin.setEmail(rs.getString("email"));
                admin.setCreatedAt(rs.getTimestamp("created_at"));
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in AdminDAO.authenticate: " + e.getMessage());
            e.printStackTrace();
        }
        return admin;
    }
    
    public boolean updateAdmin(Admin admin) {
        String sql = "UPDATE admin SET email = ? WHERE id = ?";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement stmt = con.prepareStatement(sql)) {
            
            stmt.setString(1, admin.getEmail());
            stmt.setInt(2, admin.getId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in AdminDAO.updateAdmin: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
}