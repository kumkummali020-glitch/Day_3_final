<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register Student</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="navbar">
        <a href="index.jsp" class="brand">College Registration Portal</a>
        <nav>
            <a href="index.jsp">Home</a>
            <a href="register">Register Student</a>
            <a href="students">Registered Students</a>
        </nav>
    </div>

    <div class="container">
        <div class="header">
            <h1>Student Registration Form</h1>
            <p>Fill in all required details below</p>
        </div>
        <div class="content">
            <c:if test="${not empty errors}">
                <div class="error-box">
                    <strong>Please fix the following errors:</strong>
                    <ul>
                        <c:forEach var="err" items="${errors}">
                            <li>${err}</li>
                        </c:forEach>
                    </ul>
                </div>
            </c:if>

            <form method="post" action="register">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="name">Student Name</label>
                        <input type="text" id="name" name="name" value="${student.name}" placeholder="e.g. Aarav Sharma" required>
                    </div>
                    <div class="form-group">
                        <label for="rollNumber">Roll Number</label>
                        <input type="text" id="rollNumber" name="rollNumber" value="${student.rollNumber}" placeholder="e.g. CS202401" required>
                    </div>
                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <input type="email" id="email" name="email" value="${student.email}" placeholder="e.g. aarav@college.edu" required>
                    </div>
                    <div class="form-group">
                        <label for="mobile">Mobile Number (10 digits)</label>
                        <input type="text" id="mobile" name="mobile" value="${student.mobile}" placeholder="e.g. 9876543210" required>
                    </div>
                    <div class="form-group">
                        <label for="department">Department</label>
                        <select id="department" name="department" required>
                            <option value="">-- Select Department --</option>
                            <option value="Computer Science" ${student.department == 'Computer Science' ? 'selected' : ''}>Computer Science</option>
                            <option value="Information Technology" ${student.department == 'Information Technology' ? 'selected' : ''}>Information Technology</option>
                            <option value="Electronics" ${student.department == 'Electronics' ? 'selected' : ''}>Electronics</option>
                            <option value="Mechanical" ${student.department == 'Mechanical' ? 'selected' : ''}>Mechanical</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="semester">Semester</label>
                        <select id="semester" name="semester" required>
                            <option value="">-- Select Semester --</option>
                            <option value="1st" ${student.semester == '1st' ? 'selected' : ''}>1st Semester</option>
                            <option value="2nd" ${student.semester == '2nd' ? 'selected' : ''}>2nd Semester</option>
                            <option value="3rd" ${student.semester == '3rd' ? 'selected' : ''}>3rd Semester</option>
                            <option value="4th" ${student.semester == '4th' ? 'selected' : ''}>4th Semester</option>
                            <option value="5th" ${student.semester == '5th' ? 'selected' : ''}>5th Semester</option>
                            <option value="6th" ${student.semester == '6th' ? 'selected' : ''}>6th Semester</option>
                            <option value="7th" ${student.semester == '7th' ? 'selected' : ''}>7th Semester</option>
                            <option value="8th" ${student.semester == '8th' ? 'selected' : ''}>8th Semester</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label>Gender</label>
                    <div class="radio-group">
                        <label><input type="radio" name="gender" value="Male" ${student.gender == 'Male' ? 'checked' : ''} required> Male</label>
                        <label><input type="radio" name="gender" value="Female" ${student.gender == 'Female' ? 'checked' : ''}> Female</label>
                        <label><input type="radio" name="gender" value="Other" ${student.gender == 'Other' ? 'checked' : ''}> Other</label>
                    </div>
                </div>

                <div style="margin-top: 20px; display: flex; gap: 12px;">
                    <button type="submit" class="btn">Submit Registration</button>
                    <button type="reset" class="btn btn-secondary">Reset</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
