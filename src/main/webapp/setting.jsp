<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Student, model.Company, model.Admin" %>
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
    
    String dashboardUrl = "";
    String userType = "";
    if (user instanceof Student) {
        dashboardUrl = "student_dashboard.jsp";
        userType = "Student";
    } else if (user instanceof Company) {
        dashboardUrl = "company_dashboard.jsp";
        userType = "Company";
    } else if (user instanceof Admin) {
        dashboardUrl = "admin_dashboard.jsp";
        userType = "Admin";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Settings</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark 
        <%= user instanceof Student ? "bg-primary" : user instanceof Company ? "bg-success" : "bg-dark" %>">
        <div class="container">
            <a class="navbar-brand" href="#">Placement System</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="<%= dashboardUrl %>">Dashboard</a>
                <a class="nav-link" href="LogoutServlet">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header">
                        <h4>Settings</h4>
                    </div>
                    <div class="card-body">
                        <ul class="nav nav-tabs" id="settingsTab" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="profile-tab" data-bs-toggle="tab" 
                                    data-bs-target="#profile" type="button" role="tab">Profile Settings</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="password-tab" data-bs-toggle="tab" 
                                    data-bs-target="#password" type="button" role="tab">Change Password</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="privacy-tab" data-bs-toggle="tab" 
                                    data-bs-target="#privacy" type="button" role="tab">Privacy</button>
                            </li>
                        </ul>
                        
                        <div class="tab-content mt-3" id="settingsTabContent">
                            <!-- Profile Settings -->
                            <div class="tab-pane fade show active" id="profile" role="tabpanel">
                                <form>
                                    <div class="mb-3">
                                        <label class="form-label">User Type</label>
                                        <input type="text" class="form-control" value="<%= userType %>" readonly>
                                    </div>
                                    <% if (user instanceof Student) { 
                                        Student student = (Student) user; %>
                                        <div class="mb-3">
                                            <label class="form-label">Email Notifications</label>
                                            <select class="form-select">
                                                <option selected>Enabled</option>
                                                <option>Disabled</option>
                                            </select>
                                        </div>
                                        <div class="mb-3 form-check">
                                            <input type="checkbox" class="form-check-input" id="profileVisible" checked>
                                            <label class="form-check-label" for="profileVisible">Make profile visible to companies</label>
                                        </div>
                                    <% } else if (user instanceof Company) { 
                                        Company company = (Company) user; %>
                                        <div class="mb-3">
                                            <label class="form-label">Recruitment Status</label>
                                            <select class="form-select">
                                                <option selected>Active</option>
                                                <option>Paused</option>
                                            </select>
                                        </div>
                                        <div class="mb-3 form-check">
                                            <input type="checkbox" class="form-check-input" id="autoNotify" checked>
                                            <label class="form-check-label" for="autoNotify">Auto-notify eligible students</label>
                                        </div>
                                    <% } else { %>
                                        <div class="mb-3">
                                            <label class="form-label">System Notifications</label>
                                            <select class="form-select">
                                                <option selected>All Notifications</option>
                                                <option>Important Only</option>
                                                <option>None</option>
                                            </select>
                                        </div>
                                    <% } %>
                                    <button type="submit" class="btn btn-primary">Save Settings</button>
                                </form>
                            </div>
                            
                            <!-- Change Password -->
                            <div class="tab-pane fade" id="password" role="tabpanel">
                                <form>
                                    <div class="mb-3">
                                        <label class="form-label">Current Password</label>
                                        <input type="password" class="form-control" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">New Password</label>
                                        <input type="password" class="form-control" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Confirm New Password</label>
                                        <input type="password" class="form-control" required>
                                    </div>
                                    <button type="submit" class="btn btn-primary">Change Password</button>
                                </form>
                            </div>
                            
                            <!-- Privacy Settings -->
                            <div class="tab-pane fade" id="privacy" role="tabpanel">
                                <div class="mb-3">
                                    <label class="form-label">Data Sharing</label>
                                    <select class="form-select">
                                        <option selected>Share with registered companies only</option>
                                        <option>Share with all placement partners</option>
                                        <option>Do not share my data</option>
                                    </select>
                                </div>
                                <div class="mb-3 form-check">
                                    <input type="checkbox" class="form-check-input" id="analytics" checked>
                                    <label class="form-check-label" for="analytics">Allow usage analytics</label>
                                </div>
                                <div class="mb-3 form-check">
                                    <input type="checkbox" class="form-check-input" id="marketing">
                                    <label class="form-check-label" for="marketing">Receive marketing emails</label>
                                </div>
                                <button type="submit" class="btn btn-primary">Save Privacy Settings</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>