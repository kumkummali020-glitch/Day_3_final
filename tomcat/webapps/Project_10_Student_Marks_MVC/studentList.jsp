<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Student Records</title>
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
            <h1>All Student Marks Records</h1>
            <p>In-memory runtime records (reset on server restart)</p>
        </div>
        <div class="content">
            <form method="get" action="marks" class="search-bar">
                <input type="hidden" name="action" value="search">
                <input type="text" name="rollNumber" placeholder="Search by Roll Number (e.g. CS202401)" required>
                <button type="submit" class="btn">Search</button>
            </form>

            <c:if test="${not empty searchError}">
                <div class="error-box">${searchError}</div>
            </c:if>

            <c:choose>
                <c:when test="${empty students}">
                    <p>No student records found. <a href="marks">Enter marks for a student</a>.</p>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th>Roll No</th>
                                <th>Name</th>
                                <th>Department</th>
                                <th>Total</th>
                                <th>%</th>
                                <th>Status</th>
                                <th>Grade</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="s" items="${students}">
                                <tr>
                                    <td>${s.rollNumber}</td>
                                    <td>${s.name}</td>
                                    <td>${s.department}</td>
                                    <td>${s.totalMarks}</td>
                                    <td>${s.percentage}%</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${s.status == 'PASS'}">
                                                <span class="badge badge-pass">PASS</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-fail">FAIL</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${s.grade}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
