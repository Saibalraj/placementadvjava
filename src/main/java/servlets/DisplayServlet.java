package servlets;

import dao.StudentDAO;
import dao.CompanyDAO;
import dao.JobPostingDAO;
import dao.ApplicationDAO;
import model.Student;
import model.Company;
import model.JobPosting;
import model.Application;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class DisplayServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String type = request.getParameter("type");
        
        System.out.println("=== DISPLAY OPERATION ===");
        System.out.println("Type: " + type);
        
        try {
            if ("student".equals(type)) {
                displayStudents(request, response);
            } else if ("company".equals(type)) {
                displayCompanies(request, response);
            } else if ("jobs".equals(type)) {
                displayJobs(request, response);
            } else if ("applications".equals(type)) {
                displayApplications(request, response);
            } else {
                response.sendRedirect("admin_dashboard.jsp?error=Invalid display type");
            }
        } catch (Exception e) {
            System.out.println("❌ Error in DisplayServlet: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?error=Server error occurred");
        }
    }
    
    private void displayStudents(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        StudentDAO studentDAO = new StudentDAO();
        List<Student> students = studentDAO.getAllStudents();
        request.setAttribute("students", students);
        request.getRequestDispatcher("display.jsp?type=student").forward(request, response);
    }
    
    private void displayCompanies(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        CompanyDAO companyDAO = new CompanyDAO();
        List<Company> companies = companyDAO.getAllCompanies();
        request.setAttribute("companies", companies);
        request.getRequestDispatcher("display.jsp?type=company").forward(request, response);
    }
    
    private void displayJobs(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        JobPostingDAO jobDAO = new JobPostingDAO();
        List<JobPosting> jobs = jobDAO.getAllJobPostings();
        request.setAttribute("jobs", jobs);
        request.getRequestDispatcher("jobs.jsp").forward(request, response);
    }
    
    private void displayApplications(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String userType = (String) session.getAttribute("userType");
        
        ApplicationDAO applicationDAO = new ApplicationDAO();
        List<Application> applications = null;
        
        if ("student".equals(userType)) {
            Student student = (Student) session.getAttribute("student");
            applications = applicationDAO.getApplicationsByStudent(student.getId());
            request.setAttribute("applications", applications);
            request.getRequestDispatcher("student_applications.jsp").forward(request, response);
        } else if ("company".equals(userType)) {
            Company company = (Company) session.getAttribute("company");
            String jobIdParam = request.getParameter("jobId");
            if (jobIdParam != null) {
                int jobId = Integer.parseInt(jobIdParam);
                applications = applicationDAO.getApplicationsByJob(jobId);
                request.setAttribute("applications", applications);
                request.getRequestDispatcher("company_applications.jsp").forward(request, response);
            }
        }
    }
}