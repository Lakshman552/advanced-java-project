
package com.service;

import java.io.IOException;
import javax.servlet.http.HttpSession;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.CourseDAO;
import com.model.Course;

@WebServlet("/ViewCourses")
public class ViewCourses extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
    	HttpSession session = request.getSession(false);

    	if (session == null ||
    	    session.getAttribute("student") == null) {

    	    response.sendRedirect("login.jsp");
    	    return;
    	}

        List<Course> courses =
                new CourseDAO().getAllCourses();

        request.setAttribute("courses", courses);

        request.getRequestDispatcher("courses.jsp")
               .forward(request, response);
        
    }
}
