package controller;

import java.io.File;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import dao.DocumentDAO;
import model.Document;
import model.Student;

@WebServlet("/DocumentServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 10, // 10MB
    maxRequestSize = 1024 * 1024 * 50 // 50MB
)
public class DocumentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DocumentDAO documentDAO;
    private static final String SAVE_DIR = "uploads/documents"; // Sub-folder for documents

    public void init() {
        documentDAO = new DocumentDAO();
    }

    // This method DISPLAYS the page with the document list and upload form
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        Student student = (session != null) ? (Student) session.getAttribute("currentStudent") : null;

        if (student == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        try {
            // Get the list of already uploaded documents
            List<Document> documentList = documentDAO.getDocumentsByStudentId(student.getId());
            request.setAttribute("documentList", documentList);
            
            // Forward to the JSP
            RequestDispatcher dispatcher = request.getRequestDispatcher("/documents.jsp");
            dispatcher.forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error loading documents: " + e.getMessage());
            response.sendRedirect("StudentDashboardController");
        }
    }

    // This method HANDLES the file UPLOAD
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        Student student = (session != null) ? (Student) session.getAttribute("currentStudent") : null;

        if (student == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        try {
            // Get form fields
            String documentType = request.getParameter("documentType");
            Part filePart = request.getPart("documentFile");
            String originalFileName = getFileName(filePart);

            // --- File Saving Logic ---
            String appPath = request.getServletContext().getRealPath("");
            String savePath = appPath + File.separator + SAVE_DIR;
            
            File fileSaveDir = new File(savePath);
            if (!fileSaveDir.exists()) {
                fileSaveDir.mkdirs(); // Create parent dirs as well
            }
            
            // Create a unique file name to prevent collisions
            String fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
            String uniqueFileName = student.getId() + "_" + documentType.replaceAll("\\s", "_") + "_" + System.currentTimeMillis() + fileExtension;
            
            // Write the file to the server
            filePart.write(savePath + File.separator + uniqueFileName);
            
            // Create relative path to store in DB
            String dbFilePath = SAVE_DIR + "/" + uniqueFileName;
            // --- End File Saving Logic ---

            // Create Document model to save to DB
            Document newDoc = new Document(student.getId(), documentType, dbFilePath, originalFileName);
            
            boolean success = documentDAO.addDocument(newDoc);

            if (success) {
                session.setAttribute("successMessage", "Document uploaded successfully!");
            } else {
                session.setAttribute("errorMessage", "Failed to upload document.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error uploading document: " + e.getMessage());
        }
        
        // Redirect back to the DocumentServlet (doGet) to refresh the page
        response.sendRedirect("DocumentServlet");
    }
    
    // Helper method to get file name from Part
    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] tokens = contentDisp.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return new File(token.substring(token.indexOf("=") + 2, token.length() - 1)).getName();
            }
        }
        return "";
    }
}
