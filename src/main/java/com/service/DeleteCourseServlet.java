
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.CourseDAO;

@WebServlet("/DeleteCourseServlet")
public class DeleteCourseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        try {
            int courseId = Integer.parseInt(
                    request.getParameter("courseId"));

            CourseDAO dao = new CourseDAO();

            if (dao.deleteCourse(courseId)) {
                response.sendRedirect("manage-courses.jsp?success=deleted");
            } else {
                response.sendRedirect("manage-courses.jsp?error=delete");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage-courses.jsp?error=delete");
        }
    }
}
