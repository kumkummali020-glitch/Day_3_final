<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Validation Error</title>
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
            <h1>Input Error</h1>
            <p>Please check your submission</p>
        </div>
        <div class="content">
            <div class="error-box">
                <strong>Error:</strong> ${errorMessage}
            </div>
            <a href="marks" class="btn">Back to Marks Form</a>
        </div>
    </div>
</body>
</html>
