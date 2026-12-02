<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Verify Session Value</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Session Verification Page</h1>
            <p>Reading sessionScope.studentName on another JSP</p>
        </div>
        <div class="content">
            <div class="info-box">
                <p><strong>Stored Student Name:</strong>
                    ${not empty sessionScope.studentName ? sessionScope.studentName : "No student name found in session."}
                </p>
                <p><strong>Session ID:</strong> <%= session.getId() %></p>
                <p><strong>Application Total Visits:</strong> ${applicationScope.appVisits}</p>
            </div>

            <div style="margin-top: 20px;">
                <a href="index.jsp" class="btn">Back to Home</a>
                <a href="index.jsp?action=clear" class="btn btn-danger">Clear Session</a>
            </div>
        </div>
    </div>
</body>
</html>
