
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.StudentDAO;

@WebServlet("/DeleteStudentServlet")
public class DeleteStudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("admin") == null) {

            response.sendRedirect("admin-login.jsp");
            return;
        }

        try {

            int id = Integer.parseInt(
                request.getParameter("id"));

            StudentDAO dao = new StudentDAO();

            boolean result = dao.deleteStudent(id);

            if (result) {

                response.sendRedirect(
                    "ViewStudentsServlet?deleted=success");

            } else {

                response.sendRedirect(
                    "ViewStudentsServlet?deleted=failed");
            }

        } catch (NumberFormatException e) {

            response.sendRedirect("ViewStudentsServlet");
        }
    }
}
