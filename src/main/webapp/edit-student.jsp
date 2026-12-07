
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Student" %>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    Student student = (Student) request.getAttribute("student");

    if (student == null) {
        response.sendRedirect("ViewStudentsServlet");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Edit Student</title>

<style>

body {
    font-family: Arial, sans-serif;
    background: #f1f5f9;
    margin: 0;
    padding: 40px;
}

.container {
    max-width: 650px;
    margin: auto;
    background: white;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 3px 15px #ddd;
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
    border: 1px solid #ccc;
    border-radius: 6px;
    box-sizing: border-box;
}

button {
    width: 100%;
    padding: 13px;
    margin-top: 25px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #172554;
}

.back {
    display: block;
    text-align: center;
    margin-top: 20px;
    color: #2563eb;
    text-decoration: none;
}

.error {
    color: #dc2626;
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

    <h2>Edit Student Details</h2>

    <% if (request.getAttribute("error") != null) { %>
        <p class="error">
            <%= request.getAttribute("error") %>
        </p>
    <% } %>

    <form action="StudentEditServlet" method="post">

        <input type="hidden" name="id"
               value="<%= student.getId() %>">

        <label>Student Name</label>

        <input type="text" name="name"
               value="<%= student.getName() %>" required>

        <label>Email Address</label>

        <input type="email" name="email"
               value="<%= student.getEmail() %>" required>

        <label>Mobile Number</label>

        <input type="tel" name="mobile"
               value="<%= student.getMobile() %>"
               pattern="[0-9]{10}" maxlength="10" required>

        <label>Department</label>

        <input type="text" name="department"
               value="<%= student.getDepartment() %>" required>

        <button type="submit">Update Student</button>

    </form>

    <a href="ViewStudentsServlet" class="back">
        Back to Manage Students
    </a>

</div>

</body>
</html>
