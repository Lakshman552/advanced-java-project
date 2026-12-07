
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Admin" %>
<%@ page import="com.dao.StudentDAO" %>
<%@ page import="com.dao.CourseDAO" %>
<%@ page import="com.dao.RegistrationDAO" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");

    if (admin == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    int totalStudents = new StudentDAO().getAllStudents().size();

    int totalCourses = new CourseDAO().getAllCourses().size();

    int totalRegistrations =
        new RegistrationDAO().getAllRegistrations().size();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f1f5f9;
}

.sidebar {
    width: 250px;
    height: 100vh;
    background: #172554;
    color: white;
    position: fixed;
    padding: 25px 15px;
}

.sidebar h2 {
    margin-bottom: 35px;
}

.sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 15px;
    margin-bottom: 10px;
    border-radius: 7px;
}

.sidebar a:hover {
    background: #2563eb;
}

.main {
    margin-left: 250px;
    padding: 35px;
}

h1 {
    color: #172554;
}

.subtitle {
    color: #64748b;
}

.cards {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 22px;
    margin-top: 35px;
}

.card {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 3px 12px #ddd;
}

.card h3 {
    color: #64748b;
    margin-top: 0;
}

.number {
    font-size: 35px;
    font-weight: bold;
    margin: 12px 0;
}

.blue {
    color: #2563eb;
}

.green {
    color: #16a34a;
}

.purple {
    color: #9333ea;
}

.welcome {
    background: white;
    padding: 25px;
    margin-top: 30px;
    border-radius: 12px;
    box-shadow: 0 3px 12px #ddd;
}

@media(max-width: 800px) {
    .sidebar {
        width: 100%;
        height: auto;
        position: relative;
    }

    .main {
        margin-left: 0;
    }

    .cards {
        grid-template-columns: 1fr;
    }
}
</style>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<div class="sidebar">

    <h2>Admin Panel</h2>

    <a href="admin-dashboard.jsp">Dashboard</a>

    <a href="manage-courses.jsp">Manage Courses</a>

    <a href="ViewStudentsServlet">Manage Students</a>

    <a href="AdminRegistrationServlet">Registration Reports</a>

    <a href="LogoutAdminServlet">Logout</a>

</div>

<div class="main">

    <h1>Welcome, <%= admin.getAdminName() %>!</h1>

    <p class="subtitle">
        Course Registration System - Administration
    </p>

    <div class="cards">

        <div class="card">
            <h3>Total Students</h3>
            <div class="number blue">
                <%= totalStudents %>
            </div>
            <p>Registered Students</p>
        </div>

        <div class="card">
            <h3>Total Courses</h3>
            <div class="number green">
                <%= totalCourses %>
            </div>
            <p>Available Courses</p>
        </div>

        <div class="card">
            <h3>Total Registrations</h3>
            <div class="number purple">
                <%= totalRegistrations %>
            </div>
            <p>Course Enrollments</p>
        </div>

    </div>

    <div class="welcome">

        <h2>Admin Dashboard</h2>

        <p>Welcome to your administration panel.</p>

        <p>
            Manage courses, students and registrations
            from the sidebar.
        </p>

    </div>

</div>

</body>
</html>
