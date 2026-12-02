<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Marks Management - MVC</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="navbar">
        <a href="index.jsp" class="brand">Marks Management (MVC)</a>
        <nav>
            <a href="index.jsp">Dashboard</a>
            <a href="marks">Enter Marks</a>
            <a href="marks?action=list">All Records</a>
        </nav>
    </div>

    <div class="container">
        <div class="header">
            <h1>Student Marks Management System</h1>
            <p>Mini Project 2: JSP + Servlet + MVC Architecture</p>
        </div>
        <div class="content" style="text-align: center;">
            <p>Enter 5-subject marks, calculate total, percentage, PASS/FAIL status, and grade using strict MVC separation.</p>
            <div class="hero-actions">
                <a href="marks" class="btn">Enter Student Marks</a>
                <a href="marks?action=list" class="btn btn-secondary">View All Records &amp; Search</a>
            </div>
        </div>
    </div>
</body>
</html>
