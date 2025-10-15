package servlets;

import dao.StudentDAO;
import dao.CompanyDAO;
import dao.JobPostingDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class DeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String type = request.getParameter("type");
        int id = Integer.parseInt(request.getParameter("id"));
        
        System.out.println("=== DELETE OPERATION ===");
        System.out.println("Type: " + type + ", ID: " + id);
        
        boolean success = false;
        
        try {
            if ("student".equals(type)) {
                StudentDAO studentDAO = new StudentDAO();
                success = studentDAO.deleteStudent(id);
            } else if ("company".equals(type)) {
                CompanyDAO companyDAO = new CompanyDAO();
                success = companyDAO.deleteCompany(id);
            } else if ("job".equals(type)) {
                JobPostingDAO jobDAO = new JobPostingDAO();
                success = jobDAO.deleteJobPosting(id);
            }
            
            if (success) {
                System.out.println("✅ " + type + " deleted successfully: " + id);
                response.sendRedirect("DisplayServlet?type=" + type + "&message=" + type + " deleted successfully");
            } else {
                System.out.println("❌ Failed to delete " + type);
                response.sendRedirect("DisplayServlet?type=" + type + "&error=Failed to delete " + type);
            }
        } catch (Exception e) {
            System.out.println("❌ Error in DeleteServlet: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("DisplayServlet?type=" + type + "&error=Server error occurred");
        }
    }
}