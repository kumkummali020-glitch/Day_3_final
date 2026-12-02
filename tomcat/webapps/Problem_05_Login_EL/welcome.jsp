<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome - Student Portal</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Welcome to Student Portal</h1>
            <p>Personalized Greeting via Expression Language</p>
        </div>
        <div class="content">
            <div class="welcome-box">
                <h2>Hello, ${sessionScope.loggedInUser}!</h2>
                <p>You have successfully logged in.</p>
                <p><strong>Login Time:</strong> ${loginTime}</p>
            </div>
            <a href="login?action=logout" class="btn">Logout</a>
        </div>
    </div>
</body>
</html>
