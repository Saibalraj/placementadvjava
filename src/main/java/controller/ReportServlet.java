package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.StudentDAO;
import dao.CompanyDAO;
import dao.JobDAO;
import dao.ApplicationDAO;
import model.PlacedStudentDTO;

@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private StudentDAO studentDAO;
    private CompanyDAO companyDAO;
    private JobDAO jobDAO;
    private ApplicationDAO applicationDAO;

    public void init() {
        studentDAO = new StudentDAO();
        companyDAO = new CompanyDAO();
        jobDAO = new JobDAO();
        applicationDAO = new ApplicationDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Security Check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        try {
            // 1. Fetch all the counts
            int studentCount = studentDAO.getStudentCount();
            int companyCount = companyDAO.getCompanyCount();
            int jobCount = jobDAO.getJobCount();
            int applicationCount = applicationDAO.getApplicationCount();
            int placedCount = applicationDAO.getPlacedStudentCount();

            // 2. Fetch the detailed list for the table
            List<PlacedStudentDTO> placedStudents = applicationDAO.getPlacedStudentDetails();

            // 3. Set all statistics as request attributes
            request.setAttribute("studentCount", studentCount);
            request.setAttribute("companyCount", companyCount);
            request.setAttribute("jobCount", jobCount);
            request.setAttribute("applicationCount", applicationCount);
            request.setAttribute("placedCount", placedCount);
            request.setAttribute("placedStudents", placedStudents);

            // 4. Forward to the new JSP report page
            RequestDispatcher dispatcher = request.getRequestDispatcher("/system_report.jsp");
            dispatcher.forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error generating report: " + e.getMessage());
            response.sendRedirect("admin_dashboard.jsp");
        }
    }
}