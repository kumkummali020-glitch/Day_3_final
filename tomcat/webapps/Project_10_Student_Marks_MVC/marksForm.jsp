<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enter Student Marks</title>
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
            <h1>Enter Student Marks</h1>
            <p>All marks must be between 0 and 100</p>
        </div>
        <div class="content">
            <form method="post" action="marks">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="name">Student Name</label>
                        <input type="text" id="name" name="name" placeholder="e.g. Priya Verma" required>
                    </div>
                    <div class="form-group">
                        <label for="rollNumber">Roll Number</label>
                        <input type="text" id="rollNumber" name="rollNumber" placeholder="e.g. CS202401" required>
                    </div>
                    <div class="form-group">
                        <label for="department">Department</label>
                        <select id="department" name="department" required>
                            <option value="">-- Select Department --</option>
                            <option value="Computer Science">Computer Science</option>
                            <option value="Information Technology">Information Technology</option>
                            <option value="Electronics">Electronics</option>
                            <option value="Mechanical">Mechanical</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="subject1">Subject 1 Marks</label>
                        <input type="number" id="subject1" name="subject1" min="0" max="100" required>
                    </div>
                    <div class="form-group">
                        <label for="subject2">Subject 2 Marks</label>
                        <input type="number" id="subject2" name="subject2" min="0" max="100" required>
                    </div>
                    <div class="form-group">
                        <label for="subject3">Subject 3 Marks</label>
                        <input type="number" id="subject3" name="subject3" min="0" max="100" required>
                    </div>
                    <div class="form-group">
                        <label for="subject4">Subject 4 Marks</label>
                        <input type="number" id="subject4" name="subject4" min="0" max="100" required>
                    </div>
                    <div class="form-group">
                        <label for="subject5">Subject 5 Marks</label>
                        <input type="number" id="subject5" name="subject5" min="0" max="100" required>
                    </div>
                </div>

                <div style="margin-top: 20px; display: flex; gap: 12px;">
                    <button type="submit" class="btn">Calculate &amp; Save</button>
                    <button type="reset" class="btn btn-secondary">Reset</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
