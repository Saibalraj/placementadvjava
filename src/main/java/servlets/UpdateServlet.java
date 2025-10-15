package servlets;

import dao.StudentDAO;
import dao.CompanyDAO;
import model.Student;
import model.Company;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class UpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String type = request.getParameter("type");
        
        System.out.println("=== UPDATE OPERATION ===");
        System.out.println("Type: " + type);
        
        try {
            if ("student".equals(type)) {
                updateStudent(request, response);
            } else if ("company".equals(type)) {
                updateCompany(request, response);
            } else {
                response.sendRedirect("index.jsp?error=Invalid operation");
            }
        } catch (Exception e) {
            System.out.println("❌ Error in UpdateServlet: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("display.jsp?type=" + type + "&error=Server error occurred");
        }
    }
    
    private void updateStudent(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Student student = new Student();
        student.setId(Integer.parseInt(request.getParameter("id")));
        student.setName(request.getParameter("name"));
        student.setDepartment(request.getParameter("department"));
        student.setCgpa(Double.parseDouble(request.getParameter("cgpa")));
        student.setPhone(request.getParameter("phone"));
        student.setSkills(request.getParameter("skills"));
        student.setAddress(request.getParameter("address"));
        student.setStatus(request.getParameter("status"));
        
        StudentDAO studentDAO = new StudentDAO();
        boolean success = studentDAO.updateStudent(student);
        
        if (success) {
            System.out.println("✅ Student updated successfully: " + student.getName());
            response.sendRedirect("DisplayServlet?type=student&message=Student updated successfully");
        } else {
            System.out.println("❌ Failed to update student");
            response.sendRedirect("update.jsp?type=student&id=" + student.getId() + "&error=Failed to update student");
        }
    }
    
    private void updateCompany(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Company company = new Company();
        company.setId(Integer.parseInt(request.getParameter("id")));
        company.setName(request.getParameter("name"));
        company.setIndustry(request.getParameter("industry"));
        company.setWebsite(request.getParameter("website"));
        company.setDescription(request.getParameter("description"));
        company.setAddress(request.getParameter("address"));
        company.setContactPerson(request.getParameter("contactPerson"));
        company.setContactPhone(request.getParameter("contactPhone"));
        company.setStatus(request.getParameter("status"));
        
        CompanyDAO companyDAO = new CompanyDAO();
        boolean success = companyDAO.updateCompany(company);
        
        if (success) {
            System.out.println("✅ Company updated successfully: " + company.getName());
            response.sendRedirect("DisplayServlet?type=company&message=Company updated successfully");
        } else {
            System.out.println("❌ Failed to update company");
            response.sendRedirect("update.jsp?type=company&id=" + company.getId() + "&error=Failed to update company");
        }
    }
}