
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.RegistrationDAO;
import com.model.Student;

@WebServlet("/EnrollCourse")
public class EnrollCourse extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                session.getAttribute("student") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        Student student =
                (Student) session.getAttribute("student");

        int courseId = Integer.parseInt(
                request.getParameter("courseId"));

        RegistrationDAO dao = new RegistrationDAO();

        boolean result = dao.enrollCourse(
                student.getId(), courseId);

        if (result) {

            response.sendRedirect("ViewRegistrations");

        } else {

            request.setAttribute("message",
                    "Already enrolled or registration failed.");

            request.getRequestDispatcher("ViewCourses")
                   .forward(request, response);
        }
    }
}
