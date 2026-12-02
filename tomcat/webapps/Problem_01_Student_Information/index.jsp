<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Information - JSP Basics</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%
        String studentName = "Aarav Sharma";
        String rollNumber = "CS2024001";
        String department = "Computer Science & Engineering";
        String semester = "6th Semester";
        String collegeName = "National Institute of Technology";
    %>

    <div class="container">
        <div class="header">
            <h1>Student Information Portal</h1>
            <p>Problem 1: JSP Basics Demonstration</p>
        </div>
        <div class="content">
            <table>
                <tr>
                    <th>Student Name</th>
                    <td><%= studentName %></td>
                </tr>
                <tr>
                    <th>Roll Number</th>
                    <td><%= rollNumber %></td>
                </tr>
                <tr>
                    <th>Department</th>
                    <td><%= department %></td>
                </tr>
                <tr>
                    <th>Semester</th>
                    <td><%= semester %></td>
                </tr>
                <tr>
                    <th>College Name</th>
                    <td><%= collegeName %></td>
                </tr>
            </table>
            <p class="footer-note">
                Generated dynamically using JSP Scriptlet &amp; Expression tags at <%= new java.util.Date() %>
            </p>
        </div>
    </div>
</body>
</html>
