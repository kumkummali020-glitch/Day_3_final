<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JSTL Conditional Result</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Student Result Checker</h1>
            <p>Problem 6: JSTL Conditional Tags (c:if, c:choose, c:when, c:otherwise)</p>
        </div>
        <div class="content">
            <form method="post" action="index.jsp">
                <div class="form-group">
                    <label for="marks">Enter Student Marks (0 - 100):</label>
                    <input type="number" id="marks" name="marks" min="0" max="100"
                           value="${param.marks}" placeholder="e.g. 78" required>
                </div>
                <button type="submit" class="btn">Check Result</button>
            </form>

            <c:if test="${not empty param.marks}">
                <c:set var="marks" value="${param.marks + 0}" />
                <div class="result-box">
                    <p><strong>Marks Obtained:</strong> ${marks} / 100</p>

                    <p><strong>Status:</strong>
                        <c:if test="${marks >= 40}">
                            <span class="badge badge-pass">PASS</span>
                        </c:if>
                        <c:if test="${marks < 40}">
                            <span class="badge badge-fail">FAIL</span>
                        </c:if>
                    </p>

                    <p><strong>Grade:</strong>
                        <c:choose>
                            <c:when test="${marks >= 75}">Distinction</c:when>
                            <c:when test="${marks >= 60}">First Class</c:when>
                            <c:when test="${marks >= 50}">Second Class</c:when>
                            <c:when test="${marks >= 40}">Pass</c:when>
                            <c:otherwise>Fail</c:otherwise>
                        </c:choose>
                    </p>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>
