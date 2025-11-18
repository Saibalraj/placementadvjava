package controller;

import java.io.File; // Import File
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig; // Import MultipartConfig
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part; // Import Part

import dao.StudentDAO;
import model.Student;

//
// CHANGE 1: ADD THIS ANNOTATION
// This enables file uploads for this servlet
//
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 10, // 10MB
    maxRequestSize = 1024 * 1024 * 50 // 50MB
)
@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO;
    
    //
    // CHANGE 2: Define a folder where files will be saved
    //
    private static final String SAVE_DIR = "uploads";

    public void init() {
        studentDAO = new StudentDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // ... (doGet method is the SAME as before) ...
        
        HttpSession session = request.getSession(false);
        Student currentStudent = (session != null) ? (Student) session.getAttribute("currentStudent") : null;

        if (currentStudent == null) {
            response.sendRedirect("index.jsp"); // Not logged in
            return;
        }

        try {
            Student studentProfile = studentDAO.getStudentProfileById(currentStudent.getId());
            
            if (studentProfile != null) {
                request.setAttribute("studentProfile", studentProfile);
                RequestDispatcher dispatcher = request.getRequestDispatcher("/student_profile.jsp");
                dispatcher.forward(request, response);
            } else {
                session.setAttribute("errorMessage", "Could not load profile.");
                response.sendRedirect("StudentDashboardController");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Database error loading profile: " + e.getMessage());
            response.sendRedirect("StudentDashboardController");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Student currentStudent = (session != null) ? (Student) session.getAttribute("currentStudent") : null;

        if (currentStudent == null) {
            response.sendRedirect("index.jsp"); // Not logged in
            return;
        }
        
        //
        // CHANGE 3: We must get the student's *existing* profile first
        // to keep the old photo path if a new one isn't uploaded.
        //
        String photoUrl;
        try {
            Student existingProfile = studentDAO.getStudentProfileById(currentStudent.getId());
            photoUrl = existingProfile.getPhotoUrl(); // Default to old photo
        } catch (SQLException e) {
            photoUrl = null; // No photo found
        }
        

        try {
            //
            // CHANGE 4: Handle the file upload
            //
            Part filePart = request.getPart("profilePhoto");
            String fileName = getFileName(filePart);
            
            // Check if user actually uploaded a new file
            if (fileName != null && !fileName.isEmpty()) {
                // Get the application's real path on the server
                String appPath = request.getServletContext().getRealPath("");
                // Create the "uploads" directory if it doesn't exist
                String savePath = appPath + File.separator + SAVE_DIR;
                
                File fileSaveDir = new File(savePath);
                if (!fileSaveDir.exists()) {
                    fileSaveDir.mkdir();
                }
                
                // Create a unique file name (e.g., "student_123.jpg")
                String fileExtension = fileName.substring(fileName.lastIndexOf("."));
                String uniqueFileName = "student_" + currentStudent.getId() + fileExtension;
                
                // Write the file to the server
                filePart.write(savePath + File.separator + uniqueFileName);
                
                // Set the photoUrl to the *relative path* to save in DB
                photoUrl = SAVE_DIR + "/" + uniqueFileName;
            }
            
            //
            // CHANGE 5: Get all other form parameters (now that they are text parts)
            //
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String rollNo = request.getParameter("rollNo");
            String branch = request.getParameter("branch");
            String phone = request.getParameter("phone");
            
            double cgpa = Double.parseDouble(request.getParameter("cgpa"));
            double tenthMarks = Double.parseDouble(request.getParameter("tenthMarks"));
            double twelfthMarks = Double.parseDouble(request.getParameter("twelfthMarks"));
            
            String resumeLink = request.getParameter("resumeLink");
            String address = request.getParameter("address");
            String skills = request.getParameter("skills");
            String githubLink = request.getParameter("githubLink");
            String linkedinLink = request.getParameter("linkedinLink");

            // Create a Student object with updated details
            Student updatedStudent = new Student(
                currentStudent.getId(),
                name, email, currentStudent.getPassword(),
                rollNo, cgpa, branch, phone,
                photoUrl, // Use the new (or old) photo path
                resumeLink, tenthMarks, twelfthMarks, address, skills,
                githubLink, linkedinLink
            );

            // Update the profile in the database
            boolean success = studentDAO.updateStudentProfile(updatedStudent);

            if (success) {
                session.setAttribute("currentStudent", updatedStudent); 
                session.setAttribute("successMessage", "Profile updated successfully!");
            } else {
                session.setAttribute("errorMessage", "Profile update failed.");
            }
            response.sendRedirect("ProfileServlet");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error updating profile: " + e.getMessage());
            response.sendRedirect("ProfileServlet");
        }
    }
    
    //
    // CHANGE 6: Add this helper method to get the file name
    //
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
