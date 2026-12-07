
<%@ page import="java.util.List" %>
<%@ page import="com.model.Course" %>
<%@ page import="com.dao.CourseDAO" %>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    CourseDAO dao = new CourseDAO();
    List<Course> courses = dao.getAllCourses();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Courses</title>

<style>
body {
    margin: 0;
    font-family: Arial;
    background: #f1f5f9;
    padding: 35px;
}

.container {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 3px 12px #ddd;
}

h2 {
    color: #172554;
}

.add-btn {
    display: inline-block;
    padding: 12px 20px;
    background: #2563eb;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    margin-bottom: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 14px;
    border-bottom: 1px solid #ddd;
    text-align: left;
}

th {
    background: #172554;
    color: white;
}
.edit-btn {
    background: #0f766e;
    color: white;
    text-decoration: none;
    padding: 8px 13px;
    border-radius: 5px;
    display: inline-block;
    margin-right: 5px;
}

.edit-btn:hover {
    background: #115e59;
}

.action-buttons {
    display: flex;
    align-items: center;
    gap: 8px;
}

.delete-btn {
    background: #dc2626;
    color: white;
    border: none;
    padding: 8px 13px;
    border-radius: 5px;
    cursor: pointer;
}
.edit-btn {
    background: #0f766e;
    color: white;
    text-decoration: none;
    padding: 8px 13px;
    border-radius: 5px;
    display: inline-block;
    margin-right: 5px;
}

.edit-btn:hover {
    background: #115e59;
}

.action-buttons {
    display: flex;
    align-items: center;
    gap: 8px;
}

.back {
    display: inline-block;
    margin-top: 20px;
    color: #2563eb;
    text-decoration: none;
}
.dashboard-btn {
    display: inline-block;
    background: #2563eb;
    color: white;
    padding: 13px 22px;
    text-decoration: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    margin-top: 20px;
    transition: 0.3s;
}

.dashboard-btn:hover {
    background: #1d4ed8;
    transform: translateY(-2px);
}
</style>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<div class="container">

    <h2>Manage Courses</h2>
    
<input
    type="text"
    id="courseSearch"
    placeholder="Search by course name, duration or fees..."
    onkeyup="searchCourses()"
    style="width:100%; padding:13px; margin:15px 0;
           border:1px solid #ccc; border-radius:7px;
           font-size:16px;">
    

    <% if ("added".equals(request.getParameter("success"))) { %>
        <p style="color:green;">Course added successfully!</p>
    <% } %>

    <% if ("deleted".equals(request.getParameter("success"))) { %>
        <p style="color:green;">Course deleted successfully!</p>
    <% } %>
    
    <% if ("updated".equals(request.getParameter("success"))) { %>
    <p style="color:green;">Course updated successfully!</p>
	<% } %>

    <% if ("delete".equals(request.getParameter("error"))) { %>
        <p style="color:red;">Unable to delete course. Check whether students are registered.</p>
    <% } %>

    <a href="add-course.jsp" class="add-btn">
        + Add New Course
    </a>

    <table id="coursesTable">

        <tr>
            <th>ID</th>
            <th>Course Name</th>
            <th>Duration</th>
            <th>Fees</th>
            <th>Actions</th>
        </tr>

        <% for (Course c : courses) { %>

        <tr>
            <td><%= c.getCourseId() %></td>
            <td><%= c.getCourseName() %></td>
            <td><%= c.getDuration() %></td>
           <td><%= String.format("%.0f", c.getFees()) %></td>
<td>
    <div class="action-buttons">

        <a href="edit-course.jsp?id=<%= c.getCourseId() %>"
           class="edit-btn">
            Edit
        </a>

        <form action="DeleteCourseServlet" method="post"
              onsubmit="return confirm('Are you sure you want to delete this course?');">

            <input type="hidden" name="courseId"
                   value="<%= c.getCourseId() %>">

            <button type="submit" class="delete-btn">
                Delete
            </button>

        </form>

    </div>
</td>
        </tr>

        <% } %>

    </table>
<a href="admin-dashboard.jsp" class="dashboard-btn">
    <span></span> Back to Dashboard
</a>
</div>

<script>
function searchCourses() {

    let input = document.getElementById("courseSearch");
    let filter = input.value.toLowerCase();

    let table = document.getElementById("coursesTable");
    let rows = table.getElementsByTagName("tr");

    for (let i = 1; i < rows.length; i++) {

        let rowText = rows[i].innerText.toLowerCase();

        if (rowText.includes(filter)) {
            rows[i].style.display = "";
        } else {
            rows[i].style.display = "none";
        }
    }
}
</script>


</body>
</html>
