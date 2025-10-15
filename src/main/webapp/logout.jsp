<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    session.invalidate();
    response.sendRedirect("index.jsp");
%><%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    session.invalidate();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Logout</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .logout-container { max-width: 500px; margin: 100px auto; text-align: center; }
    </style>
</head>
<body class="bg-light">
    <div class="container">
        <div class="logout-container">
            <div class="card shadow">
                <div class="card-body">
                    <div class="mb-4">
                        <div class="text-success mb-3">
                            <svg xmlns="http://www.w3.org/2000/svg" width="64" height="64" fill="currentColor" class="bi bi-check-circle" viewBox="0 0 16 16">
                                <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14zm0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16z"/>
                                <path d="M10.97 4.97a.235.235 0 0 0-.02.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-1.071-1.05z"/>
                            </svg>
                        </div>
                        <h3 class="card-title">Logged Out Successfully</h3>
                        <p class="text-muted">You have been successfully logged out of the Placement Management System.</p>
                    </div>
                    <div class="d-grid gap-2">
                        <a href="index.jsp" class="btn btn-primary">Back to Login</a>
                    </div>
                    <div class="mt-3">
                        <small class="text-muted">Redirecting to login page in <span id="countdown">5</span> seconds...</small>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        let seconds = 5;
        const countdownElement = document.getElementById('countdown');
        
        const countdown = setInterval(function() {
            seconds--;
            countdownElement.textContent = seconds;
            
            if (seconds <= 0) {
                clearInterval(countdown);
                window.location.href = 'index.jsp';
            }
        }, 1000);
    </script>
</body>
</html>