package servlets;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            String userType = (String) session.getAttribute("userType");
            System.out.println("=== USER LOGOUT ===");
            System.out.println("User type: " + userType);
            session.invalidate();
        }
        response.sendRedirect("index.jsp?message=Successfully logged out");
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}