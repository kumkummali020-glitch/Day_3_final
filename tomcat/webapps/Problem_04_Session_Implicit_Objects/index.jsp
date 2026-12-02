<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Demonstrate application implicit object (shared across all users)
    Integer appVisits = (Integer) application.getAttribute("appVisits");
    if (appVisits == null) {
        appVisits = 1;
    } else {
        appVisits++;
    }
    application.setAttribute("appVisits", appVisits);

    // Handle session removal
    String action = request.getParameter("action");
    if ("clear".equals(action)) {
        session.removeAttribute("studentName");
    }

    // Read studentName from request and store in session
    String inputName = request.getParameter("studentName");
    if (inputName != null && !inputName.trim().isEmpty()) {
        session.setAttribute("studentName", inputName.trim());
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Session &amp; Implicit Objects</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>JSP Implicit Objects &amp; Session Scope</h1>
            <p>Problem 4: request, session &amp; application</p>
        </div>
        <div class="content">
            <form method="post" action="index.jsp">
                <div class="form-group">
                    <label for="studentName">Enter Student Name:</label>
                    <input type="text" id="studentName" name="studentName" placeholder="e.g. Priya Verma" required>
                </div>
                <button type="submit" class="btn">Save to Session</button>
                <a href="verify.jsp" class="btn">Verify on Next Page</a>
            </form>

            <div class="info-box">
                <p><strong>Session Student Name (EL):</strong>
                    ${not empty sessionScope.studentName ? sessionScope.studentName : "Not set yet"}
                </p>
                <p><strong>Session ID:</strong> <%= session.getId() %></p>
                <p><strong>Request Method:</strong> <%= request.getMethod() %></p>
                <p><strong>Application Total Page Visits:</strong> ${applicationScope.appVisits}</p>
            </div>

            <% if (session.getAttribute("studentName") != null) { %>
                <form method="post" action="index.jsp" style="margin-top: 16px;">
                    <input type="hidden" name="action" value="clear">
                    <button type="submit" class="btn btn-danger">Remove from Session</button>
                </form>
            <% } %>
        </div>
    </div>
</body>
</html>
