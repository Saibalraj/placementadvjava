package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Company;
import util.DBConnection;


public class CompanyDAO {
    
    private static final String INSERT_COMPANY = 
        "INSERT INTO company (name, industry, hr_email, contact_person, password) VALUES (?, ?, ?, ?, ?)";
    private static final String SELECT_ALL_COMPANIES = 
        "SELECT id, name, industry, hr_email, contact_person FROM company ORDER BY name";
    private static final String AUTHENTICATE_COMPANY =
            "SELECT id, name, hr_email, password, logo_url, website, " +
            "description, industry, address, contact_person " + // Added contact_person if you use it
            "FROM company WHERE hr_email = ? AND password = ?";
    private static final String DELETE_COMPANY = 
        "DELETE FROM company WHERE id = ?";

    // --- NEW: BATCH INSERT FOR EXCEL IMPORT ---
    /**
     * Inserts a list of Company objects into the database using JDBC batch processing.
     * @param companies The list of companies to be inserted.
     * @return The total number of rows inserted.
     */
    public int batchInsertCompanies(List<Company> companies) throws SQLException {
        int insertedCount = 0;
        
        // Use try-with-resources to ensure connection is closed
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_COMPANY)) {
            
            // Set auto-commit to false for transaction management
            con.setAutoCommit(false); 

            for (Company company : companies) {
                // Set parameters for the prepared statement
                ps.setString(1, company.getName());
                ps.setString(2, company.getIndustry());
                ps.setString(3, company.getHrEmail());
                ps.setString(4, company.getContactPerson());
                ps.setString(5, company.getPassword()); // Default password from Excel/Manual entry
                
                // Add the current set of parameters to the batch queue
                ps.addBatch();
            }

            // Execute the batch and get an array of counts for each insert
            int[] results = ps.executeBatch();
            
            // Commit the transaction only if the batch executes successfully
            con.commit();
            
            // Sum the total number of inserted rows
            for (int count : results) {
                insertedCount += count;
            }

        } catch (SQLException e) {
            // Log error and rethrow after rolling back
            System.err.println("Batch Company Insert Failed. Rolling back transaction.");
            e.printStackTrace();
            throw new SQLException("Error performing batch company insert: " + e.getMessage(), e);
        }
        return insertedCount;
    }


    // --- INSERT (Registration - single record) ---
    public void insertCompany(Company company) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_COMPANY)) {
            
            ps.setString(1, company.getName());
            ps.setString(2, company.getIndustry());
            ps.setString(3, company.getHrEmail());
            ps.setString(4, company.getContactPerson());
            ps.setString(5, company.getPassword());
            ps.executeUpdate();
            
        } catch (SQLException e) {
            if (e.getErrorCode() == 1062) {
                 throw new SQLException("Company Name or HR Email already exists.", e);
            }
            throw new SQLException("Error registering company.", e);
        }
    }

 // --- LOGIN (Authentication) - THIS IS THE FIXED METHOD ---
    public Company validateLogin(String hrEmail, String password) throws SQLException {
        Company company = null;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(AUTHENTICATE_COMPANY)) {
            
            ps.setString(1, hrEmail);
            ps.setString(2, password);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    // --- FIX: Use the full constructor to load all data ---
                    // This creates a COMPLETE object for the session
                    company = new Company(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("hr_email"),
                        rs.getString("password"),
                        rs.getString("logo_url"),
                        rs.getString("website"),
                        rs.getString("description"),
                        rs.getString("industry"),
                        rs.getString("address")
                        // NOTE: You will need to add "contact_person" to your
                        // Company.java model and this constructor if you use it
                    );
                }
            }
        }
        return company; // Will be null if password was wrong
    }

    // --- READ (Student/Admin View) ---
    public List<Company> getAllCompanies() {
        List<Company> companies = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL_COMPANIES);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                companies.add(new Company(
                    rs.getInt("id"), rs.getString("name"), rs.getString("industry"), 
                    rs.getString("hr_email"), rs.getString("contact_person")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return companies;
    }
    
    // --- DELETE (Admin Action) ---
    public boolean deleteCompany(int id) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_COMPANY)) {
            
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
    // --- UPDATE (Requires implementation of SQL UPDATE statement) ---
    // public void updateCompany(Company company) throws SQLException { ... }
    
 // --- NEW METHOD: Get full profile by ID ---
    public Company getCompanyProfileById(int companyId) throws SQLException {
        Company company = null;
        String sql = "SELECT id, name, hr_email, password, logo_url, website, description, industry, address " +
                     "FROM company WHERE id = ?";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, companyId);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    company = new Company(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("hr_email"),
                        rs.getString("password"),
                        rs.getString("logo_url"),
                        rs.getString("website"),
                        rs.getString("description"),
                        rs.getString("industry"),
                        rs.getString("address")
                    );
                }
            }
        }
        return company;
    }

    // --- NEW METHOD: Update company profile ---
    public boolean updateCompanyProfile(Company company) throws SQLException {
    	String sql = "UPDATE company SET " +
                "name = ?, website = ?, description = ?, industry = ?, " +
                "address = ?, logo_url = ?, hr_email = ? " + // <-- I added hr_email
                "WHERE id = ?";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, company.getName());
            ps.setString(2, company.getWebsite());
            ps.setString(3, company.getDescription());
            ps.setString(4, company.getIndustry());
            ps.setString(5, company.getAddress());
            ps.setString(6, company.getLogoUrl());
            ps.setString(7, company.getHrEmail()); // <-- I added this line
            ps.setInt(8, company.getId());
            
            return ps.executeUpdate() > 0;
        }
    }
    
    
    
 // --- ADD THIS METHOD to CompanyDAO.java ---
    public int getCompanyCount() throws SQLException {
        String sql = "SELECT COUNT(id) FROM company";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }



























}




