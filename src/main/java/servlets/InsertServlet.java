package servlets;

import dao.StudentDAO;
import dao.CompanyDAO;
import model.Student;
import model.Company;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;


public class InsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String type = request.getParameter("type");
        
        System.out.println("=== INSERT OPERATION ===");
        System.out.println("Type: " + type);
        
        try {
            if ("student".equals(type)) {
                insertStudent(request, response);
            } else if ("company".equals(type)) {
                insertCompany(request, response);
            } else {
                response.sendRedirect("index.jsp?error=Invalid operation");
            }
        } catch (Exception e) {
            System.out.println("❌ Error in InsertServlet: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("insert.jsp?type=" + type + "&error=Server error occurred");
        }
    }
    
    private void insertStudent(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Student student = new Student();
        student.setStudentId(request.getParameter("studentId"));
        student.setName(request.getParameter("name"));
        student.setEmail(request.getParameter("email"));
        student.setPassword(request.getParameter("password"));
        student.setDepartment(request.getParameter("department"));
        student.setCgpa(Double.parseDouble(request.getParameter("cgpa")));
        student.setPhone(request.getParameter("phone"));
        student.setSkills(request.getParameter("skills"));
        student.setAddress(request.getParameter("address"));
        
        StudentDAO studentDAO = new StudentDAO();
        boolean success = studentDAO.insertStudent(student);
        
        if (success) {
            System.out.println("✅ Student inserted successfully: " + student.getName());
            response.sendRedirect("DisplayServlet?type=student&message=Student added successfully");
        } else {
            System.out.println("❌ Failed to insert student");
            response.sendRedirect("insert.jsp?type=student&error=Failed to add student");
        }
    }
    
    private void insertCompany(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Company company = new Company();
        company.setCompanyId(request.getParameter("companyId"));
        company.setName(request.getParameter("name"));
        company.setEmail(request.getParameter("email"));
        company.setPassword(request.getParameter("password"));
        company.setIndustry(request.getParameter("industry"));
        company.setWebsite(request.getParameter("website"));
        company.setDescription(request.getParameter("description"));
        company.setAddress(request.getParameter("address"));
        company.setContactPerson(request.getParameter("contactPerson"));
        company.setContactPhone(request.getParameter("contactPhone"));
        
        CompanyDAO companyDAO = new CompanyDAO();
        boolean success = companyDAO.insertCompany(company);
        
        if (success) {
            System.out.println("✅ Company inserted successfully: " + company.getName());
            response.sendRedirect("DisplayServlet?type=company&message=Company added successfully");
        } else {
            System.out.println("❌ Failed to insert company");
            response.sendRedirect("insert.jsp?type=company&error=Failed to add company");
        }
    }
}