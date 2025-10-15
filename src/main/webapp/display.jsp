<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.Student, model.Company" %>
<%
    String type = request.getParameter("type");
    if (type == null) type = "student";
    
    List<Student> students = (List<Student>) request.getAttribute("students");
    List<Company> companies = (List<Company>) request.getAttribute("companies");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Display <%= type.equals("student") ? "Students" : "Companies" %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(-45deg, #ff9a9e, #fad0c4, #fad0c4, #a1c4fd);
            background-size: 400% 400%;
            animation: gradient 15s ease infinite;
            position: relative;
        }

        @keyframes gradient {
            0% {
                background-position: 0% 50%;
            }
            50% {
                background-position: 100% 50%;
            }
            100% {
                background-position: 0% 50%;
            }
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
        }

        .navbar {
            background: rgba(255, 255, 255, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
        }

        .table-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
        }

        .table {
            border-radius: 15px;
            overflow: hidden;
        }

        .table thead th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 15px;
            font-weight: 600;
        }

        .table tbody td {
            padding: 15px;
            vertical-align: middle;
            border-color: #f1f3f4;
        }

        .table tbody tr:hover {
            background-color: rgba(102, 126, 234, 0.1);
            transform: scale(1.01);
            transition: all 0.3s ease;
        }

        .badge {
            padding: 8px 12px;
            border-radius: 10px;
            font-weight: 500;
        }

        .btn {
            border-radius: 10px;
            padding: 8px 16px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .floating-shapes {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            overflow: hidden;
        }

        .shape {
            position: absolute;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            animation: float 10s ease-in-out infinite;
        }

        .shape:nth-child(1) {
            width: 120px;
            height: 120px;
            top: 10%;
            left: 5%;
            animation-delay: 0s;
        }

        .shape:nth-child(2) {
            width: 80px;
            height: 80px;
            top: 70%;
            left: 90%;
            animation-delay: 2s;
        }

        .shape:nth-child(3) {
            width: 100px;
            height: 100px;
            top: 80%;
            left: 10%;
            animation-delay: 4s;
        }

        @keyframes float {
            0%, 100% {
                transform: translateY(0) rotate(0deg);
            }
            50% {
                transform: translateY(-20px) rotate(180deg);
            }
        }

        .page-title {
            color: #333;
            font-weight: 700;
            margin-bottom: 20px;
            text-align: center;
        }

        .action-buttons .btn {
            margin: 0 2px;
        }
    </style>
</head>
<body>
    <!-- Animated Background Shapes -->
    <div class="floating-shapes">
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
    </div>

    <nav class="navbar navbar-expand-lg navbar-light">
        <div class="container">
            <a class="navbar-brand fw-bold" href="#" style="color: #667eea;">
                <i class="fas fa-graduation-cap me-2"></i>Placement Management System
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="admin_dashboard.jsp">
                    <i class="fas fa-tachometer-alt me-1"></i>Dashboard
                </a>
                <a class="nav-link btn btn-outline-danger btn-sm ms-2" href="LogoutServlet">
                    <i class="fas fa-sign-out-alt me-1"></i>Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="table-container">
            <% if (request.getParameter("message") != null) { %>
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle me-2"></i><%= request.getParameter("message") %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>
            <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-circle me-2"></i><%= request.getParameter("error") %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>
            
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="page-title">
                    <i class="fas <%= type.equals("student") ? "fa-users" : "fa-building" %> me-2"></i>
                    <%= type.equals("student") ? "Students" : "Companies" %> List
                </h2>
                <a href="insert.jsp?type=<%= type %>" class="btn btn-primary">
                    <i class="fas fa-plus me-2"></i>Add New
                </a>
            </div>
            
            <% if (type.equals("student") && students != null) { %>
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Student ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Department</th>
                                <th>CGPA</th>
                                <th>Phone</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Student student : students) { %>
                                <tr>
                                    <td><strong><%= student.getId() %></strong></td>
                                    <td><%= student.getStudentId() %></td>
                                    <td>
                                        <i class="fas fa-user me-2"></i><%= student.getName() %>
                                    </td>
                                    <td>
                                        <i class="fas fa-envelope me-2"></i><%= student.getEmail() %>
                                    </td>
                                    <td><%= student.getDepartment() %></td>
                                    <td>
                                        <span class="badge bg-info"><%= student.getCgpa() %></span>
                                    </td>
                                    <td>
                                        <i class="fas fa-phone me-2"></i><%= student.getPhone() %>
                                    </td>
                                    <td>
                                        <span class="badge bg-<%= student.getStatus().equals("active") ? "success" : 
                                            student.getStatus().equals("placed") ? "primary" : "warning" %>">
                                            <i class="fas <%= student.getStatus().equals("active") ? "fa-check" : 
                                                student.getStatus().equals("placed") ? "fa-briefcase" : "fa-pause" %> me-1"></i>
                                            <%= student.getStatus() %>
                                        </span>
                                    </td>
                                    <td class="action-buttons">
                                        <a href="update.jsp?type=student&id=<%= student.getId() %>" 
                                           class="btn btn-warning btn-sm">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        <a href="DeleteServlet?type=student&id=<%= student.getId() %>" 
                                           class="btn btn-danger btn-sm" 
                                           onclick="return confirm('Are you sure you want to delete this student?')">
                                            <i class="fas fa-trash"></i>
                                        </a>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } else if (type.equals("company") && companies != null) { %>
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Company ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Industry</th>
                                <th>Website</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Company company : companies) { %>
                                <tr>
                                    <td><strong><%= company.getId() %></strong></td>
                                    <td><%= company.getCompanyId() %></td>
                                    <td>
                                        <i class="fas fa-building me-2"></i><%= company.getName() %>
                                    </td>
                                    <td>
                                        <i class="fas fa-envelope me-2"></i><%= company.getEmail() %>
                                    </td>
                                    <td><%= company.getIndustry() %></td>
                                    <td>
                                        <% if (company.getWebsite() != null && !company.getWebsite().isEmpty()) { %>
                                            <a href="<%= company.getWebsite() %>" target="_blank" class="btn btn-outline-primary btn-sm">
                                                <i class="fas fa-external-link-alt"></i>
                                            </a>
                                        <% } %>
                                    </td>
                                    <td>
                                        <span class="badge bg-<%= company.getStatus().equals("active") ? "success" : "warning" %>">
                                            <i class="fas <%= company.getStatus().equals("active") ? "fa-check" : "fa-pause" %> me-1"></i>
                                            <%= company.getStatus() %>
                                        </span>
                                    </td>
                                    <td class="action-buttons">
                                        <a href="update.jsp?type=company&id=<%= company.getId() %>" 
                                           class="btn btn-warning btn-sm">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        <a href="DeleteServlet?type=company&id=<%= company.getId() %>" 
                                           class="btn btn-danger btn-sm" 
                                           onclick="return confirm('Are you sure you want to delete this company?')">
                                            <i class="fas fa-trash"></i>
                                        </a>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } else { %>
                <div class="text-center py-5">
                    <i class="fas fa-inbox fa-4x text-muted mb-3"></i>
                    <h4 class="text-muted">No <%= type.equals("student") ? "students" : "companies" %> found</h4>
                    <p class="text-muted">Get started by adding a new <%= type %>.</p>
                    <a href="insert.jsp?type=<%= type %>" class="btn btn-primary">
                        <i class="fas fa-plus me-2"></i>Add First <%= type.equals("student") ? "Student" : "Company" %>
                    </a>
                </div>
            <% } %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>