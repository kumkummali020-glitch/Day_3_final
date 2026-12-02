<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration Portal</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="navbar">
        <a href="index.jsp" class="brand">College Registration Portal</a>
        <nav>
            <a href="index.jsp">Home</a>
            <a href="register">Register Student</a>
            <a href="students">Registered Students</a>
        </nav>
    </div>

    <div class="container">
        <div class="header">
            <h1>Student Registration Application</h1>
            <p>Mini Project 1: JSP + Servlets Integration</p>
        </div>
        <div class="content" style="text-align: center;">
            <p>Welcome to the Student Registration Portal. Register new students with server-side validation or view all registered records.</p>
            <div class="hero-actions">
                <a href="register" class="btn">Register New Student</a>
                <a href="students" class="btn btn-secondary">View Registered Students</a>
            </div>
        </div>
    </div>
</body>
</html>
