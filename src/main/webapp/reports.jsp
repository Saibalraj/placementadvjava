<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Admin, model.Company" %>
<%
    Object user = session.getAttribute("admin");
    if (user == null) {
        user = session.getAttribute("company");
        if (user == null) {
            response.sendRedirect("index.jsp");
            return;
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reports</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark <%= user instanceof Admin ? "bg-dark" : "bg-success" %>">
        <div class="container">
            <a class="navbar-brand" href="#">Placement System</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="<%= user instanceof Admin ? "admin_dashboard.jsp" : "company_dashboard.jsp" %>">Dashboard</a>
                <a class="nav-link" href="LogoutServlet">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="card">
            <div class="card-header">
                <h4>Placement Reports</h4>
            </div>
            <div class="card-body">
                <% if (user instanceof Admin) { %>
                    <div class="row">
                        <div class="col-md-4">
                            <div class="card text-white bg-primary">
                                <div class="card-body">
                                    <h5 class="card-title">Total Students</h5>
                                    <h2 class="card-text">156</h2>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-white bg-success">
                                <div class="card-body">
                                    <h5 class="card-title">Placed Students</h5>
                                    <h2 class="card-text">89</h2>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-white bg-info">
                                <div class="card-body">
                                    <h5 class="card-title">Placement Rate</h5>
                                    <h2 class="card-text">57%</h2>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="mt-4">
                        <h5>Department-wise Placement</h5>
                        <table class="table table-bordered">
                            <thead>
                                <tr>
                                    <th>Department</th>
                                    <th>Total Students</th>
                                    <th>Placed</th>
                                    <th>Percentage</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Computer Science</td>
                                    <td>45</td>
                                    <td>35</td>
                                    <td>78%</td>
                                </tr>
                                <tr>
                                    <td>Electronics</td>
                                    <td>38</td>
                                    <td>22</td>
                                    <td>58%</td>
                                </tr>
                                <tr>
                                    <td>Mechanical</td>
                                    <td>42</td>
                                    <td>18</td>
                                    <td>43%</td>
                                </tr>
                                <tr>
                                    <td>Civil</td>
                                    <td>31</td>
                                    <td>14</td>
                                    <td>45%</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                <% } else { %>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-body">
                                    <h5>Company Recruitment Report</h5>
                                    <p><strong>Total Applications:</strong> 234</p>
                                    <p><strong>Shortlisted:</strong> 45</p>
                                    <p><strong>Selected:</strong> 12</p>
                                    <p><strong>Success Rate:</strong> 5.1%</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-body">
                                    <h5>Top Departments</h5>
                                    <ul class="list-group">
                                        <li class="list-group-item">Computer Science (8 selected)</li>
                                        <li class="list-group-item">Electronics (3 selected)</li>
                                        <li class="list-group-item">Mechanical (1 selected)</li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                <% } %>
                
                <div class="mt-4">
                    <button class="btn btn-primary">Generate PDF Report</button>
                    <button class="btn btn-success">Export to Excel</button>
                </div>
            </div>
        </div>
    </div>
</body>
</html>