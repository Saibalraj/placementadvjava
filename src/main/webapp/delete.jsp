<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Check if admin is logged in
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Student - Placement System</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a24 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .container {
            max-width: 600px;
            width: 100%;
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            text-align: center;
        }
        .warning-icon {
            font-size: 4em;
            margin-bottom: 20px;
        }
        .header h1 {
            color: #d63031;
            margin-bottom: 10px;
        }
        .header p {
            color: #666;
            margin-bottom: 30px;
            line-height: 1.6;
        }
        .form-group {
            margin-bottom: 30px;
            text-align: left;
        }
        label {
            display: block;
            margin-bottom: 10px;
            font-weight: bold;
            color: #333;
            font-size: 18px;
        }
        input {
            width: 100%;
            padding: 15px;
            border: 2px solid #e1e1e1;
            border-radius: 8px;
            font-size: 16px;
            transition: border-color 0.3s ease;
            box-sizing: border-box;
        }
        input:focus {
            outline: none;
            border-color: #ff6b6b;
        }
        .btn-group {
            display: flex;
            gap: 15px;
            justify-content: center;
        }
        .btn {
            padding: 15px 30px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }
        .btn-danger {
            background: linear-gradient(45deg, #ff6b6b, #ee5a24);
            color: white;
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .confirmation {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 8px;
            padding: 15px;
            margin: 20px 0;
            text-align: left;
        }
        .confirmation h4 {
            color: #856404;
            margin-bottom: 10px;
        }
        .student-info {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
            margin: 20px 0;
            display: none;
        }
        .student-info h4 {
            color: #333;
            margin-bottom: 10px;
        }
        .error-message {
            background: #e74c3c;
            color: white;
            padding: 10px;
            border-radius: 5px;
            margin: 10px 0;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="warning-icon">⚠️</div>
        
        <div class="header">
            <h1>🗑️ Delete Student Record</h1>
            <p>
                This action cannot be undone. Please ensure you have the correct registration number 
                before proceeding. All associated placement data will be permanently deleted.
            </p>
        </div>

        <!-- Display Error Message -->
        <% if (request.getParameter("error") != null) { %>
            <div class="error-message">
                <%= request.getParameter("error") %>
            </div>
        <% } %>

        <div class="confirmation">
            <h4>⚠️ Important Notice</h4>
            <p>
                Deleting a student record will permanently remove all information including:
            </p>
            <ul>
                <li>Personal details and academic records</li>
                <li>Placement information and company details</li>
                <li>Eligibility data and interview history</li>
            </ul>
        </div>

        <form action="DeleteServlet" method="post" id="deleteForm">
            <div class="form-group">
                <label for="regnNo">Enter Registration Number to Delete</label>
                <input type="text" id="regnNo" name="regnNo" required 
                       placeholder="e.g., 2024CSE001" autocomplete="off">
            </div>

            <div id="studentPreview" class="student-info">
                <h4>Student to be deleted:</h4>
                <div id="studentDetails"></div>
            </div>

            <div class="btn-group">
                <button type="submit" class="btn btn-danger" id="deleteBtn">🗑️ Delete Permanently</button>
                <a href="admin_dashboard.jsp" class="btn btn-secondary">🚫 Cancel</a>
            </div>
        </form>
    </div>

    <script>
        // Preview student before deletion
        document.getElementById('regnNo').addEventListener('blur', function() {
            const regnNo = this.value.trim();
            if (regnNo) {
                // Simulate fetching student data (in real app, this would be an AJAX call)
                setTimeout(() => {
                    document.getElementById('studentPreview').style.display = 'block';
                    document.getElementById('studentDetails').innerHTML = `
                        <p><strong>Registration No:</strong> ${regnNo}</p>
                        <p><strong>Name:</strong> John Doe (Sample Data)</p>
                        <p><strong>Branch:</strong> CSE</p>
                        <p><em>Note: In actual implementation, this would fetch real data</em></p>
                    `;
                }, 500);
            } else {
                document.getElementById('studentPreview').style.display = 'none';
            }
        });

        // Confirmation before deletion
        document.getElementById('deleteForm').addEventListener('submit', function(e) {
            const regnNo = document.getElementById('regnNo').value;
            if (!confirm(`Are you absolutely sure you want to delete student with Registration Number: ${regnNo}? This action cannot be undone!`)) {
                e.preventDefault();
            } else {
                document.getElementById('deleteBtn').innerHTML = '⏳ Deleting...';
                document.getElementById('deleteBtn').disabled = true;
            }
        });

        // Enter key prevention
        document.getElementById('regnNo').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                e.preventDefault();
            }
        });
    </script>
</body>
</html>