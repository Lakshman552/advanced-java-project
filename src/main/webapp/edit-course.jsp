
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.dao.CourseDAO" %>
<%@ page import="com.model.Course" %>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    Course course = null;

    try {
        int id = Integer.parseInt(request.getParameter("id"));
        course = new CourseDAO().getCourseById(id);
    } catch (Exception e) {
        response.sendRedirect("manage-courses.jsp");
        return;
    }

    if (course == null) {
        response.sendRedirect("manage-courses.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Course | CourseHub</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 30px;
            font-family: Arial, sans-serif;
            background: #f1f5f9;
        }

        .container {
            max-width: 550px;
            margin: 40px auto;
            padding: 35px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px #ddd;
        }

        h2 {
            text-align: center;
            color: #172554;
        }

        .subtitle {
            text-align: center;
            color: #64748b;
            margin-bottom: 30px;
        }

        label {
            display: block;
            margin: 18px 0 8px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 15px;
        }

        .actions {
            display: flex;
            gap: 12px;
            margin-top: 28px;
        }

        button, .cancel {
            flex: 1;
            padding: 13px;
            border: none;
            border-radius: 8px;
            text-align: center;
            text-decoration: none;
            cursor: pointer;
            font-size: 15px;
        }

        button {
            background: #2563eb;
            color: white;
        }

        .cancel {
            background: #e2e8f0;
            color: #172554;
        }
    </style>
    <link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<div class="container">

    <h2>Edit Course</h2>

    <p class="subtitle">
        Update your course information
    </p>

    <form action="UpdateCourseServlet" method="post">

        <input type="hidden" name="courseId"
               value="<%= course.getCourseId() %>">

        <label>Course Name</label>
        <input type="text" name="courseName"
               value="<%= course.getCourseName() %>" required>

        <label>Duration</label>
        <input type="text" name="duration"
               value="<%= course.getDuration() %>" required>

        <label>Course Fees (₹)</label>
        <input type="number" name="fees"
               value="<%= String.format(java.util.Locale.US, "%.0f", course.getFees()) %>"
               min="0" step="1" required>

        <div class="actions">
            <button type="submit">Save Changes</button>

            <a href="manage-courses.jsp" class="cancel">
                Cancel
            </a>
        </div>

    </form>

</div>

</body>
</html>
