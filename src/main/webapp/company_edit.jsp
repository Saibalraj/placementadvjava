<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Edit Company</title>
    <!-- Simple CSS to match your company_list.jsp -->
    <style>
        body { font-family: Arial, sans-serif; background-color: #ecf0f1; margin: 0; padding: 0; }
        .header { background-color: #203864; color: white; padding: 20px; display: flex; justify-content: space-between; align-items: center; }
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
        <h1>Edit Company</h1>
        <a href="${pageContext.request.contextPath}/CompanyServlet?action=list">← Back to Company List</a>
    </div>

    <div class="container">
        <h2>Editing Company: ${company.name}</h2>
        
        <form action="UpdateServlet" method="POST">
            <!-- Hidden fields to pass the ID and type -->
            <input type="hidden" name="type" value="company">
            <input type="hidden" name="id" value="${company.id}">
            
            <div class="form-group">
                <label for="name">Company Name</label>
                <input type="text" id="name" name="name" value="${company.name}" required>
            </div>
            
            <div class="form-group">
                <label for="industry">Industry</label>
                <input type="text" id="industry" name="industry" value="${company.industry}" required>
            </div>
            
            <div class="form-group">
                <label for="hrEmail">HR Email</label>
                <input type="email" id="hrEmail" name="hrEmail" value="${company.hrEmail}" required>
            </div>
            
            <%-- 
            <div class="form-group">
                <label for="contactPerson">Contact Person</label>
                <input type="text" id="contactPerson" name="contactPerson" value="${company.contactPerson}" required>
            </div>
            --%>
            
            <div>
                <button type="submit" class="btn btn-primary">Save Changes</button>
            </div>
        </form>
    </div>
</body>
</html>