package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Document;
import util.DBConnection;

public class DocumentDAO {

    // Get all documents for a specific student
    public List<Document> getDocumentsByStudentId(int studentId) throws SQLException {
        List<Document> documents = new ArrayList<>();
        String sql = "SELECT * FROM student_document WHERE student_id = ? ORDER BY uploaded_on DESC";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, studentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    documents.add(new Document(
                        rs.getInt("id"),
                        rs.getInt("student_id"),
                        rs.getString("document_type"),
                        rs.getString("file_path"),
                        rs.getString("file_name"),
                        rs.getTimestamp("uploaded_on")
                    ));
                }
            }
        }
        return documents;
    }

    // Add a new document record to the database
    public boolean addDocument(Document doc) throws SQLException {
        String sql = "INSERT INTO student_document (student_id, document_type, file_path, file_name, uploaded_on) VALUES (?, ?, ?, ?, NOW())";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, doc.getStudentId());
            ps.setString(2, doc.getDocumentType());
            ps.setString(3, doc.getFilePath());
            ps.setString(4, doc.getFileName());
            
            return ps.executeUpdate() > 0;
        }
    }

    // Get a single document's details (needed for deletion)
    public Document getDocumentById(int documentId) throws SQLException {
        String sql = "SELECT * FROM student_document WHERE id = ?";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, documentId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Document(
                        rs.getInt("id"),
                        rs.getInt("student_id"),
                        rs.getString("document_type"),
                        rs.getString("file_path"),
                        rs.getString("file_name"),
                        rs.getTimestamp("uploaded_on")
                    );
                }
            }
        }
        return null; // Not found
    }
    
    // Delete a document from the database
    public boolean deleteDocument(int documentId, int studentId) throws SQLException {
        // We include student_id in the WHERE clause for security,
        // ensuring a student can only delete their own document.
        String sql = "DELETE FROM student_document WHERE id = ? AND student_id = ?";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, documentId);
            ps.setInt(2, studentId);
            
            return ps.executeUpdate() > 0;
        }
    }
}
