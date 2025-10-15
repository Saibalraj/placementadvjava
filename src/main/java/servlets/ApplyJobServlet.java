package servlets;

import dao.ApplicationDAO;
import model.Application;
import model.Student;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class ApplyJobServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Student student = (Student) session.getAttribute("student");
        
        if (student == null) {
            response.sendRedirect("index.jsp?error=Please login as student first");
            return;
        }
        
        int jobId = Integer.parseInt(request.getParameter("jobId"));
        String coverLetter = request.getParameter("coverLetter");
        
        System.out.println("=== JOB APPLICATION ===");
        System.out.println("Student: " + student.getName() + ", Job ID: " + jobId);
        
        try {
            ApplicationDAO applicationDAO = new ApplicationDAO();
            
            // Check if already applied
            if (applicationDAO.hasApplied(student.getId(), jobId)) {
                response.sendRedirect("jobs.jsp?error=You have already applied for this job");
                return;
            }
            
            Application application = new Application();
            application.setStudentId(student.getId());
            application.setJobId(jobId);
            application.setCoverLetter(coverLetter);
            
            boolean success = applicationDAO.applyForJob(application);
            
            if (success) {
                System.out.println("✅ Job application submitted successfully");
                response.sendRedirect("jobs.jsp?message=Application submitted successfully");
            } else {
                System.out.println("❌ Failed to submit application");
                response.sendRedirect("jobs.jsp?error=Failed to submit application");
            }
        } catch (Exception e) {
            System.out.println("❌ Error in ApplyJobServlet: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("jobs.jsp?error=Server error occurred");
        }
    }
}