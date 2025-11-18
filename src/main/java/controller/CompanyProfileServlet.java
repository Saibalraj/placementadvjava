package controller;

import java.io.File; // --- FIX 1: Add new imports ---
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig; // --- FIX 2: Add annotation ---
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part; // --- FIX 1: Add new imports ---

import dao.CompanyDAO;
import model.Company;

@WebServlet("/CompanyProfileServlet")
@MultipartConfig( // --- FIX 2: Add annotation ---
    fileSizeThreshold = 1024 * 1024 * 1,  // 1 MB
    maxFileSize = 1024 * 1024 * 5,  // 5 MB
    maxRequestSize = 1024 * 1024 * 10 // 10 MB
)
public class CompanyProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CompanyDAO companyDAO;
    // --- FIX 3: Define a save directory ---
    private static final String SAVE_DIR = "uploads/company_logos";

    public void init() {
        companyDAO = new CompanyDAO();
    }

    // --- doGet is unchanged ---
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        Integer companyId = (session != null) ? (Integer) session.getAttribute("companyId") : null;

        if (companyId == null) {
            response.sendRedirect("index.jsp"); 
            return;
        }

        try {
            Company companyProfile = companyDAO.getCompanyProfileById(companyId);
            if (companyProfile != null) {
                request.setAttribute("companyProfile", companyProfile);
                RequestDispatcher dispatcher = request.getRequestDispatcher("/company_profile.jsp");
                dispatcher.forward(request, response);
            } else {
                session.setAttribute("errorMessage", "Could not load company profile.");
                response.sendRedirect("CompanyDashboardController");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Database error loading profile: " + e.getMessage());
            response.sendRedirect("CompanyDashboardController");
        }
    }

    // --- doPost is UPDATED ---
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Company currentCompany = (session != null) ? (Company) session.getAttribute("currentCompany") : null;

        if (currentCompany == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        try {
            // Get text data from the form
            String name = request.getParameter("name");
            String website = request.getParameter("website");
            String description = request.getParameter("description");
            String industry = request.getParameter("industry");
            String address = request.getParameter("address");

            // --- FIX 4: New File Upload Logic ---
            Part filePart = request.getPart("logoFile");
            String originalFileName = getFileName(filePart);
            String logoDbPath = currentCompany.getLogoUrl(); // Keep old path by default

            // Check if a new file was actually uploaded
            if (originalFileName != null && !originalFileName.isEmpty() && filePart.getSize() > 0) {
                
                // Get the real path on the server
                String appPath = request.getServletContext().getRealPath("");
                String savePath = appPath + File.separator + SAVE_DIR;
                
                // Create the "uploads/company_logos" directory if it doesn't exist
                File fileSaveDir = new File(savePath);
                if (!fileSaveDir.exists()) {
                    fileSaveDir.mkdirs(); // Use mkdirs() to create parent directories
                }

                // Create a unique file name to prevent overwrites
                String fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
                String uniqueFileName = "company_" + currentCompany.getId() + "_" + System.currentTimeMillis() + fileExtension;
                
                // Save the file to the server
                filePart.write(savePath + File.separator + uniqueFileName);
                
                // Set the path to be saved in the database
                logoDbPath = SAVE_DIR + "/" + uniqueFileName;
                
                // TODO: You could add logic here to delete the old logo file
            }
            // --- End of File Upload Logic ---

            // Update the Company object in memory
            currentCompany.setName(name);
            currentCompany.setWebsite(website);
            currentCompany.setDescription(description);
            currentCompany.setIndustry(industry);
            currentCompany.setAddress(address);
            currentCompany.setLogoUrl(logoDbPath); // Set the new (or old) path

            // Update the profile in the database
            boolean success = companyDAO.updateCompanyProfile(currentCompany);

            if (success) {
                session.setAttribute("currentCompany", currentCompany);
                session.setAttribute("companyUser", currentCompany);
                session.setAttribute("successMessage", "Profile updated successfully!");
            } else {
                session.setAttribute("errorMessage", "Profile update failed.");
            }
            
            response.sendRedirect("CompanyProfileServlet"); 

        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Database error updating profile: " + e.getMessage());
            response.sendRedirect("CompanyProfileServlet");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            response.sendRedirect("CompanyProfileServlet");
        }
    }

    // --- FIX 5: Add the helper method to get file name ---
    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] tokens = contentDisp.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                // The file name may be in quotes
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }
}