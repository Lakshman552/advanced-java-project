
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

@WebServlet("/AdminRegistrationServlet")
public class AdminRegistrationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                session.getAttribute("admin") == null) {

            response.sendRedirect("admin-login.jsp");
            return;
        }

        RegistrationDAO dao = new RegistrationDAO();

        List<Registration> list = dao.getAllRegistrations();

        request.setAttribute("registrations", list);

        request.getRequestDispatcher("admin-registrations.jsp")
               .forward(request, response);
    }
}
