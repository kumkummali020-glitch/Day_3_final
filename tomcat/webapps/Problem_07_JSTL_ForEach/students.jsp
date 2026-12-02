<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student List - JSTL c:forEach</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Student Directory</h1>
            <p>Problem 7: JSTL &lt;c:forEach&gt; &amp; JavaBean</p>
        </div>
        <div class="content">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Roll Number</th>
                        <th>Student Name</th>
                        <th>Department</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="student" items="${studentList}" varStatus="loop">
                        <tr>
                            <td>${loop.count}</td>
                            <td>${student.rollNumber}</td>
                            <td>${student.name}</td>
                            <td>${student.department}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
