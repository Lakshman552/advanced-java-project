
<%@ page import="java.util.List" %>
<%@ page import="com.model.Course" %>
<%@ page import="com.model.Student" %>

<%
Student student = (Student) session.getAttribute("student");

if (student == null) {
    response.sendRedirect("login.jsp");
    return;
}

List<Course> courses =
    (List<Course>) request.getAttribute("courses");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Available Courses</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
            text-align: center;
        }

        table {
            width: 80%;
            margin: 30px auto;
            border-collapse: collapse;
            background: white;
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
            background: green;
            color: white;
            padding: 8px 15px;
            border: none;
            cursor: pointer;
        }
    </style>
    <link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<h1>Available Courses</h1>

<p style="color:red">${message}</p>

<table>

<tr>
    <th>Course ID</th>
    <th>Course Name</th>
    <th>Duration</th>
    <th>Fees</th>
    <th>Action</th>
</tr>

<%
if (courses != null) {
    for (Course course : courses) {
%>

<tr>

    <td><%= course.getCourseId() %></td>

    <td><%= course.getCourseName() %></td>

    <td><%= course.getDuration() %></td>

   <td><%= String.format("%.0f", course.getFees()) %></td>

    <td>
        <form action="EnrollCourse" method="post">

            <input type="hidden"
                   name="courseId"
                   value="<%= course.getCourseId() %>">

            <button type="submit">Enroll Now</button>

        </form>
    </td>

</tr>

<%
    }
}
%>

</table>

<a href="dashboard.jsp">Back to Dashboard</a>

</body>
</html>
