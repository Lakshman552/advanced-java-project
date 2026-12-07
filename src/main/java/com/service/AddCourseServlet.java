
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

@WebServlet("/AddCourseServlet")
public class AddCourseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        try {
            String name = request.getParameter("courseName");
            String duration = request.getParameter("duration");
            double fees = Double.parseDouble(request.getParameter("fees"));

            if (name == null || name.trim().isEmpty()
                    || duration == null || duration.trim().isEmpty()
                    || fees < 0) {
                response.sendRedirect("add-course.jsp?error=invalid");
                return;
            }

            Course course = new Course();

            course.setCourseName(name.trim());
            course.setDuration(duration.trim());
            course.setFees(fees);

            CourseDAO dao = new CourseDAO();

            if (dao.addCourse(course)) {
                response.sendRedirect("manage-courses.jsp?success=added");
            } else {
                response.sendRedirect("add-course.jsp?error=failed");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("add-course.jsp?error=invalid");
        }
    }
}
