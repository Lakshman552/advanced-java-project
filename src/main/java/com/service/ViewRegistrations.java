
package com.service;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.RegistrationDAO;
import com.model.Registration;
import com.model.Student;

@WebServlet("/ViewRegistrations")
public class ViewRegistrations extends HttpServlet {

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

        Student student =
                (Student) session.getAttribute("student");

        RegistrationDAO dao = new RegistrationDAO();

        List<Registration> list =
                dao.getRegistrations(student.getId());

        request.setAttribute("registrations", list);

        request.getRequestDispatcher("myregistrations.jsp")
               .forward(request, response);
    }
}
