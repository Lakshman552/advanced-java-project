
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

@WebServlet("/DeleteRegistration")
public class DeleteRegistration extends HttpServlet {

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

        int registrationId = Integer.parseInt(
                request.getParameter("registrationId"));

        RegistrationDAO dao = new RegistrationDAO();

        dao.deleteRegistration(
                registrationId, student.getId());

        response.sendRedirect("ViewRegistrations");
    }
}
