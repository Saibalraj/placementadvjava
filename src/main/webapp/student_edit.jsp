<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Edit Student</title>
    <!-- Simple CSS to match your student_list.jsp -->
    <style>
        body { font-family: Arial, sans-serif; background-color: #ecf0f1; margin: 0; padding: 0; }
        .header { background-color: #2c3e50; color: white; padding: 20px; display: flex; justify-content: space-between; align-items: center; }
        .header a { color: #f39c12; text-decoration: none; font-weight: bold; }
        .container { padding: 30px 20px; max-width: 600px; margin: 20px auto; background: white; box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1); border-radius: 8px; }
        h2 { color: #34495e; margin-bottom: 25px; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: #555; }
        .form-group input { width: 95%; padding: 10px 12px; border: 1px solid #ccc; border-radius: 4px; font-size: 16px; }
        .btn { padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; font-weight: 600; }
        .btn-primary { background-color: #3498db; color: white; }
    </style>
</head>
<body>
    <div class="header">
        <h1>Edit Student</h1>
        <a href="${pageContext.request.contextPath}/StudentServlet?action=list">← Back to Student List</a>
    </div>

    <div class="container">
        <h2>Editing Student: ${student.name}</h2>
        
        <form action="UpdateServlet" method="POST">
            <!-- Hidden fields to pass the ID and type -->
            <input type="hidden" name="type" value="student">
            <input type="hidden" name="id" value="${student.id}">
            
            <div class="form-group">
                <label for="rollNo">Roll No.</label>
                <input type="text" id="rollNo" name="rollNo" value="${student.rollNo}" required>
            </div>
            
            <div class="form-group">
                <label for="name">Name</label>
                <input type="text" id="name" name="name" value="${student.name}" required>
            </div>
            
            <div class="form-group">
                <label for="branch">Branch</label>
                <input type="text" id="branch" name="branch" value="${student.branch}" required>
            </div>
            
            <div class="form-group">
                <label for="cgpa">CGPA</label>
                <input type="number" step="0.01" id="cgpa" name="cgpa" value="${student.cgpa}" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" value="${student.email}" required>
            </div>
            
            <div>
                <button type="submit" class="btn btn-primary">Save Changes</button>
            </div>
        </form>
    </div>
</body>
</html>