package dao;

import model.Company;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CompanyDAO {
    
    public Company authenticate(String email, String password) {
        Company company = null;
        String sql = "SELECT * FROM company WHERE email = ? AND password = ? AND status='active'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, email);
            stmt.setString(2, password);
            
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                company = extractCompanyFromResultSet(rs);
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in CompanyDAO.authenticate: " + e.getMessage());
            e.printStackTrace();
        }
        return company;
    }
    
    public boolean insertCompany(Company company) {
        String sql = "INSERT INTO company (company_id, name, email, password, industry, website, description, address, contact_person, contact_phone) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, company.getCompanyId());
            stmt.setString(2, company.getName());
            stmt.setString(3, company.getEmail());
            stmt.setString(4, company.getPassword());
            stmt.setString(5, company.getIndustry());
            stmt.setString(6, company.getWebsite());
            stmt.setString(7, company.getDescription());
            stmt.setString(8, company.getAddress());
            stmt.setString(9, company.getContactPerson());
            stmt.setString(10, company.getContactPhone());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in CompanyDAO.insertCompany: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Company> getAllCompanies() {
        List<Company> companies = new ArrayList<>();
        String sql = "SELECT * FROM company ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                companies.add(extractCompanyFromResultSet(rs));
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in CompanyDAO.getAllCompanies: " + e.getMessage());
            e.printStackTrace();
        }
        return companies;
    }
    
    public Company getCompanyById(int id) {
        Company company = null;
        String sql = "SELECT * FROM company WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                company = extractCompanyFromResultSet(rs);
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in CompanyDAO.getCompanyById: " + e.getMessage());
            e.printStackTrace();
        }
        return company;
    }
    
    public boolean updateCompany(Company company) {
        String sql = "UPDATE company SET name=?, industry=?, website=?, description=?, address=?, contact_person=?, contact_phone=?, status=? WHERE id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, company.getName());
            stmt.setString(2, company.getIndustry());
            stmt.setString(3, company.getWebsite());
            stmt.setString(4, company.getDescription());
            stmt.setString(5, company.getAddress());
            stmt.setString(6, company.getContactPerson());
            stmt.setString(7, company.getContactPhone());
            stmt.setString(8, company.getStatus());
            stmt.setInt(9, company.getId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in CompanyDAO.updateCompany: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteCompany(int id) {
        String sql = "DELETE FROM company WHERE id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in CompanyDAO.deleteCompany: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public int getTotalCompanies() {
        String sql = "SELECT COUNT(*) as total FROM company";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in CompanyDAO.getTotalCompanies: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }
    
    private Company extractCompanyFromResultSet(ResultSet rs) throws SQLException {
        Company company = new Company();
        company.setId(rs.getInt("id"));
        company.setCompanyId(rs.getString("company_id"));
        company.setName(rs.getString("name"));
        company.setEmail(rs.getString("email"));
        company.setIndustry(rs.getString("industry"));
        company.setWebsite(rs.getString("website"));
        company.setDescription(rs.getString("description"));
        company.setAddress(rs.getString("address"));
        company.setContactPerson(rs.getString("contact_person"));
        company.setContactPhone(rs.getString("contact_phone"));
        company.setStatus(rs.getString("status"));
        company.setCreatedAt(rs.getTimestamp("created_at"));
        return company;
    }
}