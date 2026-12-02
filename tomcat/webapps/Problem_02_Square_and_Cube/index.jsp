<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%!
    // JSP Declaration: helper methods compiled into the generated servlet class
    public double calculateSquare(double num) {
        return num * num;
    }

    public double calculateCube(double num) {
        return num * num * num;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Square and Cube Calculator</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Square &amp; Cube Calculator</h1>
            <p>Problem 2: JSP Declaration, Scriptlet &amp; Expression</p>
        </div>
        <div class="content">
            <form method="post" action="index.jsp">
                <div class="form-group">
                    <label for="numberInput">Enter a Number:</label>
                    <input type="text" id="numberInput" name="number"
                           value="<%= request.getParameter("number") != null ? request.getParameter("number") : "" %>"
                           placeholder="e.g. 5 or 3.5" required>
                </div>
                <button type="submit" class="btn">Calculate</button>
            </form>

            <%
                String numStr = request.getParameter("number");
                if (numStr != null) {
                    numStr = numStr.trim();
                    if (numStr.isEmpty()) {
            %>
                        <div class="error">Please enter a number before submitting.</div>
            <%
                    } else {
                        try {
                            double num = Double.parseDouble(numStr);
                            double square = calculateSquare(num);
                            double cube = calculateCube(num);
            %>
                        <div class="result-box">
                            <table>
                                <tr>
                                    <th>Original Number</th>
                                    <td><%= num %></td>
                                </tr>
                                <tr>
                                    <th>Square (<%= num %> &times; <%= num %>)</th>
                                    <td><%= square %></td>
                                </tr>
                                <tr>
                                    <th>Cube (<%= num %> &times; <%= num %> &times; <%= num %>)</th>
                                    <td><%= cube %></td>
                                </tr>
                            </table>
                        </div>
            <%
                        } catch (NumberFormatException e) {
            %>
                        <div class="error">Invalid input: "<%= numStr %>" is not a valid number.</div>
            <%
                        }
                    }
                }
            %>
        </div>
    </div>
</body>
</html>
