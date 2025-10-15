<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Student, model.Admin, dao.StudentDAO" %>
<%
    Object user = session.getAttribute("student");
    if (user == null) {
        user = session.getAttribute("admin");
        if (user == null) {
            response.sendRedirect("index.jsp");
            return;
        }
    }
    
    Student student = null;
    if (user instanceof Student) {
        student = (Student) user;
    } else if (request.getParameter("id") != null) {
        int studentId = Integer.parseInt(request.getParameter("id"));
        StudentDAO studentDAO = new StudentDAO();
        student = studentDAO.getStudentByEmail(studentDAO.getStudentByEmail("dummy").getEmail()); // This needs proper implementation
    }
    
    if (student == null) {
        response.sendRedirect("display.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark <%= user instanceof Student ? "bg-primary" : "bg-dark" %>">
        <div class="container">
            <a class="navbar-brand" href="#">Placement System</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="<%= user instanceof Student ? "student_dashboard.jsp" : "admin_dashboard.jsp" %>">Dashboard</a>
                <a class="nav-link" href="LogoutServlet">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header">
                        <h4>Update Student Profile</h4>
                    </div>
                    <div class="card-body">
                        <form action="UpdateServlet" method="post">
                            <input type="hidden" name="id" value="<%= student.getId() %>">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Full Name</label>
                                        <input type="text" class="form-control" name="name" value="<%= student.getName() %>" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Department</label>
                                        <input type="text" class="form-control" name="department" value="<%= student.getDepartment() %>" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">CGPA</label>
                                        <input type="number" step="0.01" class="form-control" name="cgpa" value="<%= student.getCgpa() %>" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Skills</label>
                                        <textarea class="form-control" name="skills" rows="3"><%= student.getSkills() %></textarea>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Phone</label>
                                        <input type="tel" class="form-control" name="phone" value="<%= student.getPhone() %>" required>
                                    </div>
                                </div>
                            </div>
                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-primary">Update Profile</button>
                                <a href="<%= user instanceof Student ? "student_dashboard.jsp" : "display.jsp" %>" class="btn btn-secondary">Cancel</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>