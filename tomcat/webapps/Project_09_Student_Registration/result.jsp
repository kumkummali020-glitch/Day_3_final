<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Successful</title>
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
            <h1>Registration Confirmation</h1>
            <p>Forwarded via RequestDispatcher.forward()</p>
        </div>
        <div class="content">
            <div class="success-box">Student registered successfully!</div>
            <table>
                <tr><th>Student Name</th><td>${student.name}</td></tr>
                <tr><th>Roll Number</th><td>${student.rollNumber}</td></tr>
                <tr><th>Email</th><td>${student.email}</td></tr>
                <tr><th>Mobile Number</th><td>${student.mobile}</td></tr>
                <tr><th>Department</th><td>${student.department}</td></tr>
                <tr><th>Semester</th><td>${student.semester}</td></tr>
                <tr><th>Gender</th><td>${student.gender}</td></tr>
            </table>
            <div class="hero-actions">
                <a href="register" class="btn">Register Another Student</a>
                <a href="students" class="btn btn-secondary">View All Students</a>
            </div>
        </div>
    </div>
</body>
</html>
