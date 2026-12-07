
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Registration" %>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    List<Registration> registrations =
        (List<Registration>) request.getAttribute("registrations");

    if (registrations == null) {
        response.sendRedirect("AdminRegistrationServlet");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Reports</title>

<style>
body {
    margin: 0;
    padding: 35px;
    font-family: Arial, sans-serif;
    background: #f1f5f9;
}

.container {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 3px 12px #ddd;
    overflow-x: auto;
}

h2 {
    color: #172554;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 25px;
}

th, td {
    padding: 14px;
    text-align: left;
    border-bottom: 1px solid #ddd;
}

th {
    background: #172554;
    color: white;
}

tr:hover {
    background: #f1f5f9;
}

.back {
    display: inline-block;
    margin-top: 25px;
    padding: 12px 20px;
    background: #2563eb;
    color: white;
    text-decoration: none;
    border-radius: 6px;
}

.empty {
    text-align: center;
    color: gray;
    padding: 25px;
}
</style>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<div class="container">

    <h2>Student Course Registration Reports</h2>

    <p>Total Registrations: <%= registrations.size() %></p>

    <table>

        <tr>
            <th>Registration ID</th>
            <th>Student ID</th>
            <th>Student Name</th>
            <th>Email</th>
            <th>Course Name</th>
            <th>Duration</th>
            <th>Fees</th>
            <th>Registration Date</th>
        </tr>

        <% if (registrations.isEmpty()) { %>

            <tr>
                <td colspan="8" class="empty">
                    No registrations available.
                </td>
            </tr>

        <% } else { %>

            <% for (Registration r : registrations) { %>

                <tr>
                    <td><%= r.getRegistrationId() %></td>
                    <td><%= r.getStudentId() %></td>
                    <td><%= r.getStudentName() %></td>
                    <td><%= r.getStudentEmail() %></td>
                    <td><%= r.getCourseName() %></td>
                    <td><%= r.getDuration() %></td>
                   <td><%= String.format("%.0f", r.getFees()) %></td>
                    <td><%= r.getRegistrationDate() %></td>
                </tr>

            <% } %>

        <% } %>

    </table>

    <a href="admin-dashboard.jsp" class="back">
        Back to Dashboard
    </a>

</div>

</body>
</html>
