<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%!
    private int initCount = 0;
    private int serviceCount = 0;

    // Called once when the JSP servlet is initialized
    public void jspInit() {
        initCount++;
        System.out.println("[JSP LIFECYCLE] jspInit() called. initCount = " + initCount);
    }

    // Called once when the JSP servlet is being destroyed/unloaded
    public void jspDestroy() {
        System.out.println("[JSP LIFECYCLE] jspDestroy() called. Total requests served = " + serviceCount);
    }
%>
<%
    // Executed inside the container-generated _jspService() method on every request
    serviceCount++;
    System.out.println("[JSP LIFECYCLE] _jspService() processing request #" + serviceCount);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JSP Life Cycle Demonstration</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>JSP Life Cycle Demonstration</h1>
            <p>Problem 3: jspInit(), _jspService(), and jspDestroy()</p>
        </div>
        <div class="content">
            <p>Refresh this page to see the request counter increment and watch the Tomcat console logs.</p>
            <div class="stat-grid">
                <div class="stat-card">
                    <div class="label">jspInit() Calls</div>
                    <div class="value"><%= initCount %></div>
                </div>
                <div class="stat-card">
                    <div class="label">_jspService() Requests</div>
                    <div class="value"><%= serviceCount %></div>
                </div>
            </div>
            <div class="note">
                <strong>Console Output:</strong> Check your Tomcat console/logs for <code>[JSP LIFECYCLE]</code> messages.
                <code>jspDestroy()</code> is called when the application is undeployed or Tomcat shuts down.
            </div>
            <a href="lifecycle.jsp" class="btn">Refresh Page</a>
        </div>
    </div>
</body>
</html>
