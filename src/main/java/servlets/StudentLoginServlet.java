package servlets;

import dao.StudentDAO;
import model.Student;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/StudentLoginServlet")

public class StudentLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        System.out.println("=== STUDENT LOGIN ATTEMPT ===");
        System.out.println("Email: " + email);
        
        try {
            StudentDAO studentDAO = new StudentDAO();
            Student student = studentDAO.authenticate(email, password);
            
            if (student != null) {
                HttpSession session = request.getSession();
                session.setAttribute("student", student);
                session.setAttribute("userType", "student");
                session.setMaxInactiveInterval(30*60);
                
                System.out.println("✅ Student login successful: " + student.getName());
                response.sendRedirect("student_dashboard.jsp");
            } else {
                System.out.println("❌ Student login failed");
                request.setAttribute("error", "Invalid student credentials!");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        } catch (Exception e) {
            System.out.println("❌ Error in StudentLoginServlet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Server error occurred. Please try again.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}