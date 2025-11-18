package model;

import java.sql.Timestamp;

public class Document {
    private int id;
    private int studentId;
    private String documentType;
    private String filePath;
    private String fileName;
    private Timestamp uploadedOn;

    // Default constructor
    public Document() {
    }

    // Constructor for creating a new document to insert
    public Document(int studentId, String documentType, String filePath, String fileName) {
        this.studentId = studentId;
        this.documentType = documentType;
        this.filePath = filePath;
        this.fileName = fileName;
    }

    // Constructor for fetching from database
    public Document(int id, int studentId, String documentType, String filePath, String fileName, Timestamp uploadedOn) {
        this.id = id;
        this.studentId = studentId;
        this.documentType = documentType;
        this.filePath = filePath;
        this.fileName = fileName;
        this.uploadedOn = uploadedOn;
    }

    // --- Getters and Setters ---
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public String getDocumentType() { return documentType; }
    public void setDocumentType(String documentType) { this.documentType = documentType; }

    public String getFilePath() { return filePath; }
    public void setFilePath(String filePath) { this.filePath = filePath; }

    public String getFileName() { return fileName; }
    public void setFileName(String fileName) { this.fileName = fileName; }

    public Timestamp getUploadedOn() { return uploadedOn; }
    public void setUploadedOn(Timestamp uploadedOn) { this.uploadedOn = uploadedOn; }
}
