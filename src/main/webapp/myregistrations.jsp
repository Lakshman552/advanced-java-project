
<%@ page import="java.util.List" %>
<%@ page import="com.model.Registration" %>
<%@ page import="com.model.Student" %>

<%
Student student = (Student) session.getAttribute("student");

if (student == null) {
    response.sendRedirect("login.jsp");
    return;
}

List<Registration> registrations =
    (List<Registration>) request.getAttribute("registrations");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Registrations</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
            text-align: center;
        }

        h1 {
            color: #2563eb;
        }

        table {
            width: 80%;
            margin: 30px auto;
            background: white;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
            border: 1px solid #ddd;
        }

        th {
            background: #2563eb;
            color: white;
        }

        button {
            background: red;
            color: white;
            padding: 8px 15px;
            border: none;
            cursor: pointer;
        }

        a {
            text-decoration: none;
            color: blue;
        }
    </style>
    <link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<h1>My Course Registrations</h1>

<h3>Welcome, <%= student.getName() %></h3>

<table>

<tr>
    <th>Registration ID</th>
    <th>Course ID</th>
    <th>Registration Date</th>
    <th>Action</th>
</tr>

<%
if (registrations != null && !registrations.isEmpty()) {

    for (Registration r : registrations) {
%>

<tr>

    <td><%= r.getRegistrationId() %></td>

    <td><%= r.getCourseId() %></td>

    <td><%= r.getRegistrationDate() %></td>

    <td>

        <form action="DeleteRegistration" method="post">

            <input type="hidden"
                   name="registrationId"
                   value="<%= r.getRegistrationId() %>">

            <button type="submit">Delete</button>

        </form>

    </td>

</tr>

<%
    }

} else {
%>

<tr>
    <td colspan="4">No course registrations found.</td>
</tr>

<%
}
%>

</table>

<br>

<a href="ViewCourses">Register Another Course</a>

<br><br>

<a href="dashboard.jsp">Back to Dashboard</a>

</body>
</html>
