<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Login - EL</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Student Portal Login</h1>
            <p>Problem 5: HTML Forms &amp; Expression Language</p>
        </div>
        <div class="content">
            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="error">${errorMessage}</div>
            <% } %>

            <form method="post" action="login">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username"
                           value="${enteredUsername}" placeholder="Enter your username" required>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password"
                           placeholder="Minimum 4 characters" required>
                </div>
                <div class="btn-group">
                    <button type="submit" class="btn">Login</button>
                    <button type="reset" class="btn btn-secondary">Reset</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
