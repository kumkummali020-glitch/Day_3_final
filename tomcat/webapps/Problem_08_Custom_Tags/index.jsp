<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="my" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="col" uri="http://internship.com/tags/college" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Custom JSP Tags</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Custom JSP Tags Demonstration</h1>
            <p>Problem 8: Tag File (.tag) &amp; SimpleTagSupport</p>
        </div>
        <div class="content">
            <h3>1. Using JSP Tag File (WEB-INF/tags/collegeInfo.tag)</h3>
            <my:collegeInfo
                collegeName="National Institute of Technology"
                department="Computer Science & Engineering"
                welcomeMessage="Welcome to the Advanced Java & JSP Internship!" />

            <h3>2. Using Java SimpleTagSupport (WEB-INF/tlds/college.tld)</h3>
            <col:banner
                collegeName="National Institute of Technology"
                tagline="Empowering Future Full Stack Developers" />
        </div>
    </div>
</body>
</html>
