package controller;

import java.io.File;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.DocumentDAO;
import model.Document;
import model.Student;

@WebServlet("/DeleteDocumentServlet")
public class DeleteDocumentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DocumentDAO documentDAO;

    public void init() {
        documentDAO = new DocumentDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        Student student = (session != null) ? (Student) session.getAttribute("currentStudent") : null;

        if (student == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        try {
            int documentId = Integer.parseInt(request.getParameter("docId"));
            
            // Security Check: Get the document details
            Document doc = documentDAO.getDocumentById(documentId);
            
            // Ensure document exists and belongs to the logged-in student
            if (doc != null && doc.getStudentId() == student.getId()) {
                
                // 1. Delete physical file from server
                String appPath = request.getServletContext().getRealPath("");
                String filePath = appPath + File.separator + doc.getFilePath();
                File file = new File(filePath);
                
                if (file.exists()) {
                    file.delete();
                }
                
                // 2. Delete record from database
                documentDAO.deleteDocument(documentId, student.getId());
                
                session.setAttribute("successMessage", "Document '" + doc.getFileName() + "' deleted successfully.");
                
            } else {
                session.setAttribute("errorMessage", "Error: Document not found or you do not have permission to delete it.");
            }

        } catch (NumberFormatException e) {
            session.setAttribute("errorMessage", "Invalid document ID.");
        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Database error: " + e.getMessage());
        }
        
        response.sendRedirect("DocumentServlet");
    }
}
