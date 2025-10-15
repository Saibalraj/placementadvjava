<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.Student, model.Admin, model.Company" %>
<%
    Object user = session.getAttribute("student");
    if (user == null) {
        user = session.getAttribute("company");
        if (user == null) {
            user = session.getAttribute("admin");
            if (user == null) {
                response.sendRedirect("index.jsp");
                return;
            }
        }
    }
    
    List<Student> students = (List<Student>) request.getAttribute("students");
    String searchKeyword = (String) request.getAttribute("searchKeyword");
    if (searchKeyword == null) searchKeyword = "";
    
    String dashboardUrl = "";
    String bgGradient = "";
    if (user instanceof Student) {
        dashboardUrl = "student_dashboard.jsp";
        bgGradient = "linear-gradient(135deg, #667eea 0%, #764ba2 100%)";
    } else if (user instanceof Company) {
        dashboardUrl = "company_dashboard.jsp";
        bgGradient = "linear-gradient(135deg, #11998e 0%, #38ef7d 100%)";
    } else if (user instanceof Admin) {
        dashboardUrl = "admin_dashboard.jsp";
        bgGradient = "linear-gradient(135deg, #667eea 0%, #764ba2 100%)";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search - Campus Connect</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            background: <%= bgGradient %>;
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            background: rgba(255,255,255,0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        }
        .search-container {
            background: rgba(255,255,255,0.95);
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            backdrop-filter: blur(10px);
            margin: 20px 0;
            padding: 30px;
        }
        .search-box {
            background: linear-gradient(45deg, #4facfe, #00f2fe);
            border-radius: 15px;
            padding: 30px;
            color: white;
            margin-bottom: 30px;
        }
        .form-control {
            border-radius: 12px;
            padding: 15px 20px;
            border: 2px solid #e9ecef;
            transition: all 0.3s ease;
        }
        .form-control:focus {
            border-color: #4facfe;
            box-shadow: 0 0 0 0.2rem rgba(79, 172, 254, 0.25);
        }
        .btn-search {
            background: rgba(255,255,255,0.2);
            border: 2px solid white;
            border-radius: 12px;
            padding: 15px 30px;
            color: white;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-search:hover {
            background: white;
            color: #4facfe;
            transform: translateY(-2px);
        }
        .student-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            margin: 15px 0;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            border: none;
        }
        .student-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
        .skill-badge {
            background: linear-gradient(45deg, #4facfe, #00f2fe);
            color: white;
            border-radius: 20px;
            padding: 5px 15px;
            margin: 2px;
            font-size: 0.8rem;
            display: inline-block;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light sticky-top">
        <div class="container">
            <a class="navbar-brand fw-bold 
                <%= user instanceof Student ? "text-primary" : user instanceof Company ? "text-success" : "text-dark" %>" 
                href="#">
                <i class="fas fa-graduation-cap me-2"></i>Campus Connect
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link btn btn-outline-primary btn-sm me-2" href="<%= dashboardUrl %>">
                    <i class="fas fa-arrow-left me-1"></i>Back to Dashboard
                </a>
                <a class="nav-link btn 
                    <%= user instanceof Student ? "btn-outline-primary" : user instanceof Company ? "btn-outline-success" : "btn-outline-dark" %> btn-sm" 
                    href="LogoutServlet">
                    <i class="fas fa-sign-out-alt me-1"></i>Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="search-container">
            <!-- Search Header -->
            <div class="search-box">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h2 class="mb-3">
                            <i class="fas fa-search me-2"></i>
                            <%= user instanceof Company ? "Find Perfect Candidates" : 
                                user instanceof Admin ? "Search Student Records" : "Explore Opportunities" %>
                        </h2>
                        <p class="mb-0">
                            <%= user instanceof Company ? "Search through our talented student database to find your next hire" : 
                                user instanceof Admin ? "Search and manage student information efficiently" : 
                                "Discover companies that match your skills and aspirations" %>
                        </p>
                    </div>
                    <div class="col-md-4 text-end">
                        <i class="fas fa-search fa-4x opacity-50"></i>
                    </div>
                </div>
            </div>

            <!-- Search Form -->
            <form action="SearchServlet" method="post" class="mb-4">
                <div class="input-group input-group-lg">
                    <input type="text" class="form-control" name="keyword" value="<%= searchKeyword %>" 
                           placeholder="<%= user instanceof Company ? "Search by name, department, skills..." : 
                                           user instanceof Admin ? "Search student records..." : 
                                           "Search for companies, job roles..." %>">
                    <button type="submit" class="btn btn-search">
                        <i class="fas fa-search me-2"></i>Search
                    </button>
                </div>
            </form>

            <!-- Search Results -->
            <% if (students != null) { %>
                <div class="row">
                    <div class="col-12">
                        <h4 class="mb-4">
                            Search Results 
                            <% if (!searchKeyword.isEmpty()) { %>
                                for "<%= searchKeyword %>"
                            <% } %>
                            <span class="badge bg-primary ms-2"><%= students.size() %> results</span>
                        </h4>
                        
                        <% if (students.isEmpty()) { %>
                            <div class="text-center py-5">
                                <i class="fas fa-search fa-4x text-muted mb-3"></i>
                                <h4 class="text-muted">No results found</h4>
                                <p class="text-muted">Try adjusting your search terms or browse all records.</p>
                                <a href="display.jsp" class="btn btn-primary">
                                    <i class="fas fa-users me-2"></i>View All Records
                                </a>
                            </div>
                        <% } else { 
                            for (Student student : students) { %>
                            <div class="student-card">
                                <div class="row align-items-center">
                                    <div class="col-md-8">
                                        <h5 class="text-primary mb-2">
                                            <i class="fas fa-user-graduate me-2"></i><%= student.getName() %>
                                        </h5>
                                        <div class="row mb-2">
                                            <div class="col-md-6">
                                                <small class="text-muted">
                                                    <i class="fas fa-envelope me-2"></i><%= student.getEmail() %>
                                                </small>
                                            </div>
                                            <div class="col-md-6">
                                                <small class="text-muted">
                                                    <i class="fas fa-phone me-2"></i><%= student.getPhone() %>
                                                </small>
                                            </div>
                                        </div>
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <span class="badge bg-light text-dark">
                                                    <i class="fas fa-graduation-cap me-1"></i><%= student.getDepartment() %>
                                                </span>
                                            </div>
                                            <div class="col-md-6">
                                                <span class="badge bg-warning text-dark">
                                                    <i class="fas fa-star me-1"></i>CGPA: <%= student.getCgpa() %>
                                                </span>
                                            </div>
                                        </div>
                                        <% if (student.getSkills() != null && !student.getSkills().trim().isEmpty()) { 
                                            String[] skills = student.getSkills().split(","); %>
                                            <div>
                                                <% for(String skill : skills) { %>
                                                    <span class="skill-badge"><%= skill.trim() %></span>
                                                <% } %>
                                            </div>
                                        <% } %>
                                    </div>
                                    <div class="col-md-4 text-end">
                                        <% if (user instanceof Admin) { %>
                                            <a href="update.jsp?id=<%= student.getId() %>" class="btn btn-warning btn-sm">
                                                <i class="fas fa-edit me-1"></i>Edit
                                            </a>
                                        <% } else if (user instanceof Company) { %>
                                            <button class="btn btn-success btn-sm">
                                                <i class="fas fa-eye me-1"></i>View Profile
                                            </button>
                                            <button class="btn btn-primary btn-sm mt-1">
                                                <i class="fas fa-paper-plane me-1"></i>Contact
                                            </button>
                                        <% } else { %>
                                            <button class="btn btn-outline-primary btn-sm">
                                                <i class="fas fa-info-circle me-1"></i>Details
                                            </button>
                                        <% } %>
                                    </div>
                                </div>
                            </div>
                        <% } 
                        } %>
                    </div>
                </div>
            <% } else { %>
                <!-- Default Search Suggestions -->
                <div class="row">
                    <div class="col-md-6">
                        <div class="card border-0 shadow-sm">
                            <div class="card-body text-center">
                                <i class="fas fa-users fa-3x text-primary mb-3"></i>
                                <h5>Browse All Students</h5>
                                <p class="text-muted">View complete student database</p>
                                <a href="display.jsp" class="btn btn-outline-primary">View All</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card border-0 shadow-sm">
                            <div class="card-body text-center">
                                <i class="fas fa-filter fa-3x text-success mb-3"></i>
                                <h5>Advanced Search</h5>
                                <p class="text-muted">Use specific criteria to filter results</p>
                                <button class="btn btn-outline-success">Advanced Filters</button>
                            </div>
                        </div>
                    </div>
                </div>
            <% } %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>