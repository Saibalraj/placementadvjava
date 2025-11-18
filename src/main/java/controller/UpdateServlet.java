package controller;

import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.StudentDAO;
import model.Student;
import dao.CompanyDAO; // --- ADD COMPANY DAO ---
import model.Company; // --- ADD COMPANY MODEL ---

@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO;
    private CompanyDAO companyDAO; // --- ADD COMPANY DAO ---

    public void init() {
        studentDAO = new StudentDAO();
        companyDAO = new CompanyDAO(); // --- INITIALIZE COMPANY DAO ---
    }

    /**
     * Handles the GET request.
     * This method fetches the existing data and shows the edit form.
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String type = request.getParameter("type");
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            
            if ("student".equals(type)) {
                // Student logic (you already have this)
                Student existingStudent = studentDAO.getStudentProfileById(id);
                if (existingStudent != null) {
                    request.setAttribute("student", existingStudent);
                    RequestDispatcher dispatcher = request.getRequestDispatcher("/student_edit.jsp");
                    dispatcher.forward(request, response);
                } else {
                    session.setAttribute("errorMessage", "Student not found.");
                    response.sendRedirect("StudentServlet?action=list");
                }
                
            // --- THIS IS THE NEW LOGIC ---
            } else if ("company".equals(type)) {
                // Company logic
                Company existingCompany = companyDAO.getCompanyProfileById(id); // Use the full profile method
                if (existingCompany != null) {
                    request.setAttribute("company", existingCompany);
                    RequestDispatcher dispatcher = request.getRequestDispatcher("/company_edit.jsp");
                    dispatcher.forward(request, response);
                } else {
                    session.setAttribute("errorMessage", "Company not found.");
                    response.sendRedirect("CompanyServlet?action=list");
                }
            // --- END OF NEW LOGIC ---
                
            } else {
                response.sendRedirect("admin_dashboard.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error loading record for edit: " + e.getMessage());
            response.sendRedirect("admin_dashboard.jsp");
        }
    }

    /**
     * Handles the POST request.
     * This method receives the form data and saves the changes.
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String type = request.getParameter("type");
        
        try {
            if ("student".equals(type)) {
                // Student update logic (you already have this)
                int id = Integer.parseInt(request.getParameter("id"));
                Student studentToUpdate = studentDAO.getStudentProfileById(id);
                
                studentToUpdate.setName(request.getParameter("name"));
                studentToUpdate.setEmail(request.getParameter("email"));
                studentToUpdate.setRollNo(request.getParameter("rollNo"));
                studentToUpdate.setBranch(request.getParameter("branch"));
                studentToUpdate.setCgpa(Double.parseDouble(request.getParameter("cgpa")));

                studentDAO.updateStudentProfile(studentToUpdate);
                
                session.setAttribute("successMessage", "Student updated successfully.");
                response.sendRedirect("StudentServlet?action=list");
                
            // --- THIS IS THE NEW LOGIC ---
            } else if ("company".equals(type)) {
                // Company update logic
                int id = Integer.parseInt(request.getParameter("id"));
                
                // Fetch the full object, so we don't lose data
                Company companyToUpdate = companyDAO.getCompanyProfileById(id);
                
                // Update only the fields from the admin edit form
                companyToUpdate.setName(request.getParameter("name"));
                companyToUpdate.setIndustry(request.getParameter("industry"));
                companyToUpdate.setHrEmail(request.getParameter("hrEmail"));
                // companyToUpdate.setContactPerson(request.getParameter("contactPerson")); // Add this if you have it in your model
                
                // Use the DAO method that saves the full profile
                companyDAO.updateCompanyProfile(companyToUpdate); 
                
                session.setAttribute("successMessage", "Company updated successfully.");
                response.sendRedirect("CompanyServlet?action=list");
            // --- END OF NEW LOGIC ---
                
            } else {
                response.sendRedirect("admin_dashboard.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error updating record: " + e.getMessage());
            if ("student".equals(type)) {
                response.sendRedirect("StudentServlet?action=list");
            } else {
                response.sendRedirect("CompanyServlet?action=list");
            }
        }
    }
}