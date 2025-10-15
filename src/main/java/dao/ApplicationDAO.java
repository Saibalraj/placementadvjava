package dao;

import model.Application;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ApplicationDAO {
    
    public boolean applyForJob(Application application) {
        String sql = "INSERT INTO application (student_id, job_id, cover_letter) VALUES (?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, application.getStudentId());
            stmt.setInt(2, application.getJobId());
            stmt.setString(3, application.getCoverLetter());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in ApplicationDAO.applyForJob: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Application> getApplicationsByStudent(int studentId) {
        List<Application> applications = new ArrayList<>();
        String sql = "SELECT a.*, j.title as job_title, c.name as company_name " +
                    "FROM application a " +
                    "JOIN job_posting j ON a.job_id = j.id " +
                    "JOIN company c ON j.company_id = c.id " +
                    "WHERE a.student_id = ? ORDER BY a.applied_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                applications.add(extractApplicationFromResultSet(rs));
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in ApplicationDAO.getApplicationsByStudent: " + e.getMessage());
            e.printStackTrace();
        }
        return applications;
    }
    
    public List<Application> getApplicationsByJob(int jobId) {
        List<Application> applications = new ArrayList<>();
        String sql = "SELECT a.*, s.name as student_name, s.email as student_email, s.department, s.cgpa " +
                    "FROM application a " +
                    "JOIN student s ON a.student_id = s.id " +
                    "WHERE a.job_id = ? ORDER BY a.applied_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, jobId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                applications.add(extractApplicationFromResultSet(rs));
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in ApplicationDAO.getApplicationsByJob: " + e.getMessage());
            e.printStackTrace();
        }
        return applications;
    }
    
    public boolean updateApplicationStatus(int applicationId, String status) {
        String sql = "UPDATE application SET status = ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            stmt.setInt(2, applicationId);
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in ApplicationDAO.updateApplicationStatus: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean hasApplied(int studentId, int jobId) {
        String sql = "SELECT COUNT(*) as count FROM application WHERE student_id = ? AND job_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, studentId);
            stmt.setInt(2, jobId);
            
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt("count") > 0;
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in ApplicationDAO.hasApplied: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
    
    private Application extractApplicationFromResultSet(ResultSet rs) throws SQLException {
        Application application = new Application();
        application.setId(rs.getInt("id"));
        application.setStudentId(rs.getInt("student_id"));
        application.setJobId(rs.getInt("job_id"));
        application.setStudentName(rs.getString("student_name"));
        application.setJobTitle(rs.getString("job_title"));
        application.setCompanyName(rs.getString("company_name"));
        application.setAppliedDate(rs.getTimestamp("applied_date"));
        application.setStatus(rs.getString("status"));
        application.setCoverLetter(rs.getString("cover_letter"));
        return application;
    }
}