
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.CourseDAO;
import com.model.Course;

@WebServlet("/UpdateCourseServlet")
public class UpdateCourseServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        try {
            int courseId = Integer.parseInt(
                request.getParameter("courseId"));

            String courseName = request.getParameter("courseName");
            String duration = request.getParameter("duration");
            double fees = Double.parseDouble(
                request.getParameter("fees"));

            if (courseName == null || courseName.trim().isEmpty()
                    || duration == null || duration.trim().isEmpty()
                    || fees < 0) {
                response.sendRedirect(
                    "edit-course.jsp?id=" + courseId);
                return;
            }

            Course course = new Course();

            course.setCourseId(courseId);
            course.setCourseName(courseName.trim());
            course.setDuration(duration.trim());
            course.setFees(fees);

            CourseDAO dao = new CourseDAO();

            if (dao.updateCourse(course)) {
                response.sendRedirect(
                    "manage-courses.jsp?success=updated");
            } else {
                response.sendRedirect(
                    "edit-course.jsp?id=" + courseId);
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage-courses.jsp");
        }
    }
}
