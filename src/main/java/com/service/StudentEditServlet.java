
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.StudentDAO;
import com.model.Student;

@WebServlet("/StudentEditServlet")
public class StudentEditServlet extends HttpServlet {

    private StudentDAO dao = new StudentDAO();

    // Open Edit Student Page
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            Student student = dao.getStudentById(id);

            if (student == null) {
                response.sendRedirect("ViewStudentsServlet");
                return;
            }

            request.setAttribute("student", student);

            request.getRequestDispatcher("edit-student.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("ViewStudentsServlet");
        }
    }

    // Update Student Details
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        try {

            Student student = new Student();

            student.setId(Integer.parseInt(request.getParameter("id")));
            student.setName(request.getParameter("name").trim());
            student.setEmail(request.getParameter("email").trim());
            student.setMobile(request.getParameter("mobile").trim());
            student.setDepartment(request.getParameter("department").trim());

            if (student.getName().isEmpty()
                    || student.getEmail().isEmpty()
                    || student.getMobile().isEmpty()
                    || student.getDepartment().isEmpty()) {

                request.setAttribute("error", "All fields are required.");
                request.setAttribute("student", student);

                request.getRequestDispatcher("edit-student.jsp")
                       .forward(request, response);
                return;
            }

            boolean updated = dao.updateStudent(student);

            if (updated) {
                response.sendRedirect("ViewStudentsServlet?updated=success");
            } else {
                request.setAttribute("error",
                        "Update failed. Check the details and try again.");
                request.setAttribute("student",
                        dao.getStudentById(student.getId()));

                request.getRequestDispatcher("edit-student.jsp")
                       .forward(request, response);
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("ViewStudentsServlet");
        }
    }
}
