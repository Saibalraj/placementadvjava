package servlets;

import dao.CompanyDAO;
import model.Company;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class CompanyLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        System.out.println("=== COMPANY LOGIN ATTEMPT ===");
        System.out.println("Email: " + email);
        
        try {
            CompanyDAO companyDAO = new CompanyDAO();
            Company company = companyDAO.authenticate(email, password);
            
            if (company != null) {
                HttpSession session = request.getSession();
                session.setAttribute("company", company);
                session.setAttribute("userType", "company");
                session.setMaxInactiveInterval(30*60);
                
                System.out.println("✅ Company login successful: " + company.getName());
                response.sendRedirect("company_dashboard.jsp");
            } else {
                System.out.println("❌ Company login failed");
                request.setAttribute("error", "Invalid company credentials!");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        } catch (Exception e) {
            System.out.println("❌ Error in CompanyLoginServlet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Server error occurred. Please try again.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}