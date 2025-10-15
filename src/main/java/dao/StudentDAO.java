package dao;

import model.Student;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    
    public Student authenticate(String email, String password) {
        Student student = null;
        String sql = "SELECT * FROM student WHERE email = ? AND password = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, email);
            stmt.setString(2, password);
            
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                student = extractStudentFromResultSet(rs);
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in StudentDAO.authenticate: " + e.getMessage());
            e.printStackTrace();
        }
        return student;
    }
    
    public boolean insertStudent(Student student) {
        String sql = "INSERT INTO student (student_id, name, email, password, department, cgpa, phone, skills, address) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, student.getStudentId());
            stmt.setString(2, student.getName());
            stmt.setString(3, student.getEmail());
            stmt.setString(4, student.getPassword());
            stmt.setString(5, student.getDepartment());
            stmt.setDouble(6, student.getCgpa());
            stmt.setString(7, student.getPhone());
            stmt.setString(8, student.getSkills());
            stmt.setString(9, student.getAddress());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in StudentDAO.insertStudent: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Student> getAllStudents() {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM student ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                students.add(extractStudentFromResultSet(rs));
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in StudentDAO.getAllStudents: " + e.getMessage());
            e.printStackTrace();
        }
        return students;
    }
    
    public Student getStudentById(int id) {
        Student student = null;
        String sql = "SELECT * FROM student WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                student = extractStudentFromResultSet(rs);
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in StudentDAO.getStudentById: " + e.getMessage());
            e.printStackTrace();
        }
        return student;
    }
    
    public boolean updateStudent(Student student) {
        String sql = "UPDATE student SET name=?, department=?, cgpa=?, phone=?, skills=?, address=?, status=? WHERE id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, student.getName());
            stmt.setString(2, student.getDepartment());
            stmt.setDouble(3, student.getCgpa());
            stmt.setString(4, student.getPhone());
            stmt.setString(5, student.getSkills());
            stmt.setString(6, student.getAddress());
            stmt.setString(7, student.getStatus());
            stmt.setInt(8, student.getId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in StudentDAO.updateStudent: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteStudent(int id) {
        String sql = "DELETE FROM student WHERE id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("❌ Error in StudentDAO.deleteStudent: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public int getTotalStudents() {
        String sql = "SELECT COUNT(*) as total FROM student";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in StudentDAO.getTotalStudents: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }
    
    public int getPlacedStudents() {
        String sql = "SELECT COUNT(*) as total FROM student WHERE status = 'placed'";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            System.out.println("❌ Error in StudentDAO.getPlacedStudents: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }
    
    private Student extractStudentFromResultSet(ResultSet rs) throws SQLException {
        Student student = new Student();
        student.setId(rs.getInt("id"));
        student.setStudentId(rs.getString("student_id"));
        student.setName(rs.getString("name"));
        student.setEmail(rs.getString("email"));
        student.setDepartment(rs.getString("department"));
        student.setCgpa(rs.getDouble("cgpa"));
        student.setPhone(rs.getString("phone"));
        student.setSkills(rs.getString("skills"));
        student.setAddress(rs.getString("address"));
        student.setStatus(rs.getString("status"));
        student.setCreatedAt(rs.getTimestamp("created_at"));
        return student;
    }

	public List<Student> searchStudents(String keyword) {
		// TODO Auto-generated method stub
		return null;
	}
}