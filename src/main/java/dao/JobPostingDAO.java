package dao;

import model.JobPosting;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class JobPostingDAO {
    
    public boolean insertJobPosting(JobPosting job) {
        String sql = "INSERT INTO job_posting (company_id, title, description, requirements, package, location, job_type, posted_date, deadline) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, job.getCompanyId());
            stmt.setString(2, job.getTitle());
            stmt.setString(3, job.getDescription());
            stmt.setString(4, job.getRequirements());
            stmt.setDouble(5, job.getPackageAmount());
            stmt.setString(6, job.getLocation());
            stmt.setString(7, job.getJobType());
            stmt.setDate(8, job.getPostedDate());
            stmt.setDate(9, job.getDeadline());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in JobPostingDAO.insertJobPosting: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public List<JobPosting> getAllJobPostings() {
        List<JobPosting> jobs = new ArrayList<>();
        String sql = "SELECT jp.*, c.name as company_name FROM job_posting jp " +
                    "JOIN company c ON jp.company_id = c.id " +
                    "WHERE jp.status = 'active' AND jp.deadline >= CURDATE() " +
                    "ORDER BY jp.posted_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                jobs.add(extractJobPostingFromResultSet(rs));
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in JobPostingDAO.getAllJobPostings: " + e.getMessage());
            e.printStackTrace();
        }
        return jobs;
    }
    
    public List<JobPosting> getJobPostingsByCompany(int companyId) {
        List<JobPosting> jobs = new ArrayList<>();
        String sql = "SELECT jp.*, c.name as company_name FROM job_posting jp " +
                    "JOIN company c ON jp.company_id = c.id " +
                    "WHERE jp.company_id = ? ORDER BY jp.posted_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, companyId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                jobs.add(extractJobPostingFromResultSet(rs));
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in JobPostingDAO.getJobPostingsByCompany: " + e.getMessage());
            e.printStackTrace();
        }
        return jobs;
    }
    
    public JobPosting getJobPostingById(int id) {
        JobPosting job = null;
        String sql = "SELECT jp.*, c.name as company_name FROM job_posting jp " +
                    "JOIN company c ON jp.company_id = c.id WHERE jp.id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                job = extractJobPostingFromResultSet(rs);
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in JobPostingDAO.getJobPostingById: " + e.getMessage());
            e.printStackTrace();
        }
        return job;
    }
    
    public boolean updateJobPosting(JobPosting job) {
        String sql = "UPDATE job_posting SET title=?, description=?, requirements=?, package=?, location=?, job_type=?, deadline=?, status=? WHERE id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, job.getTitle());
            stmt.setString(2, job.getDescription());
            stmt.setString(3, job.getRequirements());
            stmt.setDouble(4, job.getPackageAmount());
            stmt.setString(5, job.getLocation());
            stmt.setString(6, job.getJobType());
            stmt.setDate(7, job.getDeadline());
            stmt.setString(8, job.getStatus());
            stmt.setInt(9, job.getId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in JobPostingDAO.updateJobPosting: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteJobPosting(int id) {
        String sql = "DELETE FROM job_posting WHERE id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in JobPostingDAO.deleteJobPosting: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    private JobPosting extractJobPostingFromResultSet(ResultSet rs) throws SQLException {
        JobPosting job = new JobPosting();
        job.setId(rs.getInt("id"));
        job.setCompanyId(rs.getInt("company_id"));
        job.setCompanyName(rs.getString("company_name"));
        job.setTitle(rs.getString("title"));
        job.setDescription(rs.getString("description"));
        job.setRequirements(rs.getString("requirements"));
        job.setPackageAmount(rs.getDouble("package"));
        job.setLocation(rs.getString("location"));
        job.setJobType(rs.getString("job_type"));
        job.setPostedDate(rs.getDate("posted_date"));
        job.setDeadline(rs.getDate("deadline"));
        job.setStatus(rs.getString("status"));
        return job;
    }
}