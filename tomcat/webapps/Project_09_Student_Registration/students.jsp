<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registered Students</title>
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
            <h1>Registered Students</h1>
            <p>In-memory runtime records</p>
        </div>
        <div class="content">
            <c:choose>
                <c:when test="${empty students}">
                    <p>No students registered yet. <a href="register">Register the first student</a>.</p>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Roll No</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Mobile</th>
                                <th>Department</th>
                                <th>Sem</th>
                                <th>Gender</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="s" items="${students}" varStatus="loop">
                                <tr>
                                    <td>${loop.count}</td>
                                    <td>${s.rollNumber}</td>
                                    <td>${s.name}</td>
                                    <td>${s.email}</td>
                                    <td>${s.mobile}</td>
                                    <td>${s.department}</td>
                                    <td>${s.semester}</td>
                                    <td>${s.gender}</td>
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
