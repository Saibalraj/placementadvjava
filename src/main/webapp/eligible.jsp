<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Student" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Check Eligibility</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container">
            <a class="navbar-brand" href="#">Placement System</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="student_dashboard.jsp">Dashboard</a>
                <a class="nav-link" href="LogoutServlet">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="card">
            <div class="card-header">
                <h4>Check Eligibility</h4>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <h5>Your Profile</h5>
                        <div class="card">
                            <div class="card-body">
                                <p><strong>CGPA:</strong> <%= student.getCgpa() %></p>
                                <p><strong>Department:</strong> <%= student.getDepartment() %></p>
                                <p><strong>Skills:</strong> <%= student.getSkills() %></p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <h5>Eligibility Status</h5>
                        <div class="card">
                            <div class="card-body">
                                <% if (student.getCgpa() >= 7.0) { %>
                                    <div class="alert alert-success">
                                        <h6>✅ Eligible for Placements</h6>
                                        <p class="mb-0">Your CGPA meets the minimum requirement.</p>
                                    </div>
                                <% } else { %>
                                    <div class="alert alert-warning">
                                        <h6>⚠️ Conditional Eligibility</h6>
                                        <p class="mb-0">Your CGPA is below the preferred threshold.</p>
                                    </div>
                                <% } %>
                                
                                <% if (student.getSkills() != null && !student.getSkills().trim().isEmpty()) { %>
                                    <div class="alert alert-info mt-2">
                                        <h6>💼 Skills Match</h6>
                                        <p class="mb-0">You have relevant skills: <%= student.getSkills() %></p>
                                    </div>
                                <% } else { %>
                                    <div class="alert alert-secondary mt-2">
                                        <h6>📝 Skills Required</h6>
                                        <p class="mb-0">Consider adding more skills to your profile.</p>
                                    </div>
                                <% } %>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="mt-4">
                    <h5>Recommended Companies</h5>
                    <div class="row">
                        <div class="col-md-4">
                            <div class="card">
                                <div class="card-body">
                                    <h6>Tech Solutions Inc.</h6>
                                    <p><small>Requirements: CGPA 7.5+, Java, SQL</small></p>
                                    <% if (student.getCgpa() >= 7.5 && student.getSkills().toLowerCase().contains("java")) { %>
                                        <span class="badge bg-success">Eligible</span>
                                    <% } else { %>
                                        <span class="badge bg-secondary">Not Eligible</span>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card">
                                <div class="card-body">
                                    <h6>Data Analytics Corp</h6>
                                    <p><small>Requirements: CGPA 7.0+, Python, Statistics</small></p>
                                    <% if (student.getCgpa() >= 7.0) { %>
                                        <span class="badge bg-success">Eligible</span>
                                    <% } else { %>
                                        <span class="badge bg-secondary">Not Eligible</span>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card">
                                <div class="card-body">
                                    <h6>Web Developers LLC</h6>
                                    <p><small>Requirements: CGPA 6.5+, HTML, CSS, JavaScript</small></p>
                                    <span class="badge bg-success">Eligible</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>