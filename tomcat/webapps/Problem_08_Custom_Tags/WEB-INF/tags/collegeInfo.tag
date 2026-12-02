<%@ tag description="Displays college information card" pageEncoding="UTF-8" %>
<%@ attribute name="collegeName" required="true" %>
<%@ attribute name="department" required="true" %>
<%@ attribute name="welcomeMessage" required="false" %>

<div class="tag-card">
    <h2>${collegeName}</h2>
    <p class="dept">Department: <strong>${department}</strong></p>
    <p class="msg">${not empty welcomeMessage ? welcomeMessage : "Welcome to our Academic Portal!"}</p>
</div>
