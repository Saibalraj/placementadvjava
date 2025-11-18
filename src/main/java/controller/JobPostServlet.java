package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.JobDAO;
import model.Job;

@WebServlet("/JobPostServlet")
public class JobPostServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private JobDAO jobDAO;

    @Override
    public void init() {
        jobDAO = new JobDAO();
    }

    // Helper method to check security
    private boolean isCompanyLoggedIn(HttpSession session, HttpServletResponse response, HttpServletRequest request) throws IOException {
        if (session == null || session.getAttribute("companyId") == null) {
            System.out.println("Session invalid or companyId missing. Redirecting to index.jsp.");
            response.sendRedirect(request.getContextPath() + "/index.jsp"); 
            return false;
        }
        return true;
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        
        // 1. Authentication Check
        if (!isCompanyLoggedIn(session, response, request)) {
            return;
        }
        
        Integer companyId = (Integer) session.getAttribute("companyId");
        String action = request.getParameter("action");
        if (action == null) {
            action = "list"; // Default action is to list jobs
        }

        try {
            switch (action) {
                // This is the case your "Post Job" links will trigger
                case "add":
                    showPostForm(request, response);
                    break;
                
                // This is the case your "Manage Jobs" links will trigger
                case "list":
                default:
                    listCompanyJobs(request, response, companyId.intValue());
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Something went wrong: " + e.getMessage());
            request.getRequestDispatcher("/company_dashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        // Security check for POST actions
        if (!isCompanyLoggedIn(session, response, request)) {
            return;
        }

        String action = request.getParameter("action");
        
        // This handles the FORM submission from job_post.jsp
        if ("insert".equals(action)) {
            insertJob(request, response, session);
        } else {
            doGet(request, response); // Fallback
        }
    }

    // This method is called by doGet (action=add)
    // It just shows the empty form.
    private void showPostForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/job_post.jsp");
        dispatcher.forward(request, response);
    }

    // This method is called by doGet (action=list)
    private void listCompanyJobs(HttpServletRequest request, HttpServletResponse response, int companyId)
            throws SQLException, ServletException, IOException {
        List<Job> jobs = jobDAO.getJobsByCompany(companyId);
        request.setAttribute("companyJobs", jobs);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/company_jobs.jsp");
        dispatcher.forward(request, response);
    }

    // This method is called by doPost (action=insert)
    private void insertJob(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws ServletException, IOException {

        try {
            // Get ID from the secure session, NOT a hidden form field
            Integer companyId = (Integer) session.getAttribute("companyId");

            String title = request.getParameter("title");
            String description = request.getParameter("description");
            double requiredCgpa = Double.parseDouble(request.getParameter("requiredCgpa"));
            double salaryPackage = Double.parseDouble(request.getParameter("salaryPackage"));

            Job job = new Job(companyId.intValue(), title, description, requiredCgpa, salaryPackage);
            jobDAO.insertJob(job);

            session.setAttribute("successMessage", "Job posted successfully!");
            // Redirect to the list view to prevent duplicate submissions
            response.sendRedirect(request.getContextPath() + "/JobPostServlet?action=list");

        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid number format for CGPA or Salary.");
            showPostForm(request, response); // Go back to the form with an error
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Database error: Failed to post job.");
            showPostForm(request, response); // Go back to the form
        }
    }
}