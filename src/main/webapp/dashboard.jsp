
<%@ page import="com.model.Student" %>

<%
Student student = (Student) session.getAttribute("student");

if (student == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
            text-align: center;
        }

        .dashboard {
            width: 500px;
            margin: 80px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
        }

        a {
            display: block;
            margin: 20px;
            padding: 12px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
    <link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<div class="dashboard">

    <h1>Welcome!</h1>

    <h2><%= student.getName() %></h2>

    <p>Email: <%= student.getEmail() %></p>

    <p>Department: <%= student.getDepartment() %></p>

    <a href="ViewCourses">View Available Courses</a>

    <a href="ViewRegistrations">My Registrations</a>

    <a href="LogoutServlet">Logout</a>

</div>

</body>
</html>
