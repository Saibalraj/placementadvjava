package servlets;

import dao.AdminDAO;
import model.Admin;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/AdminLoginServlet")

public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        System.out.println("=== ADMIN LOGIN ATTEMPT ===");
        System.out.println("Username: " + username);
        
        try {
            AdminDAO adminDAO = new AdminDAO();
            Admin admin = adminDAO.authenticate(username, password);
            
            if (admin != null) {
                HttpSession session = request.getSession();
                session.setAttribute("admin", admin);
                session.setAttribute("userType", "admin");
                session.setMaxInactiveInterval(30*60);
                
                System.out.println(" Admin login successful: " + admin.getUsername());
                response.sendRedirect("admin_dashboard.jsp");
            } else {
                System.out.println(" Admin login failed");
                request.setAttribute("error", "Invalid admin credentials!");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        } catch (Exception e) {
            System.out.println("Error in AdminLoginServlet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Server error occurred. Please try again.");
            request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("admin_dashboard.jsp");
    }
}