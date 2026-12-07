
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Course</title>

<style>
body {
    font-family: Arial;
    background: #f1f5f9;
    margin: 0;
    padding: 40px;
}

.container {
    max-width: 500px;
    margin: 40px auto;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 4px 15px #ddd;
}

h2 {
    color: #172554;
    text-align: center;
}

label {
    display: block;
    margin-top: 18px;
    font-weight: bold;
}

input {
    width: 100%;
    padding: 12px;
    margin-top: 8px;
    box-sizing: border-box;
    border: 1px solid #ccc;
    border-radius: 6px;
}

button {
    width: 100%;
    padding: 13px;
    margin-top: 25px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

button:hover {
    background: #172554;
}

a {
    display: block;
    text-align: center;
    margin-top: 20px;
    color: #2563eb;
    text-decoration: none;
}

.error {
    color: red;
    text-align: center;
}
</style>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<div class="container">

    <h2>Add New Course</h2>

    <% if ("invalid".equals(request.getParameter("error"))) { %>
        <p class="error">Please enter valid course details.</p>
    <% } %>

    <% if ("failed".equals(request.getParameter("error"))) { %>
        <p class="error">Unable to add course. Try again.</p>
    <% } %>

    <form action="AddCourseServlet" method="post">

        <label>Course Name</label>
        <input type="text" name="courseName"
               placeholder="Enter course name" required>

        <label>Duration</label>
        <input type="text" name="duration"
               placeholder="Example: 6 Months" required>

        <label>Course Fees</label>
        <input type="number" name="fees"
               placeholder="Enter fees" min="0"
               step="0.01" required>

        <button type="submit">Add Course</button>

    </form>

    <a href="manage-courses.jsp">Back to Manage Courses</a>

</div>

</body>
</html>
