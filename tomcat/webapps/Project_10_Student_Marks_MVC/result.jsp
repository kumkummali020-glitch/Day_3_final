<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Marksheet</title>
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
            <h1>Official Marksheet</h1>
            <p>${student.name} (${student.rollNumber}) &mdash; ${student.department}</p>
        </div>
        <div class="content">
            <table>
                <tr><th>Subject</th><th>Marks (out of 100)</th></tr>
                <tr><td>Subject 1</td><td>${student.subject1}</td></tr>
                <tr><td>Subject 2</td><td>${student.subject2}</td></tr>
                <tr><td>Subject 3</td><td>${student.subject3}</td></tr>
                <tr><td>Subject 4</td><td>${student.subject4}</td></tr>
                <tr><td>Subject 5</td><td>${student.subject5}</td></tr>
                <tr><th>Total Marks</th><td><strong>${student.totalMarks} / 500</strong></td></tr>
                <tr><th>Percentage</th><td><strong>${student.percentage}%</strong></td></tr>
                <tr>
                    <th>Result Status</th>
                    <td>
                        <c:choose>
                            <c:when test="${student.status == 'PASS'}">
                                <span class="badge badge-pass">PASS</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-fail">FAIL</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
                <tr><th>Grade</th><td><strong>${student.grade}</strong></td></tr>
            </table>

            <div class="hero-actions">
                <a href="marks" class="btn">Add Another Student</a>
                <a href="marks?action=list" class="btn btn-secondary">View All Records</a>
            </div>
        </div>
    </div>
</body>
</html>
