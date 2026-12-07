
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LogoutAdminServlet")
public class LogoutAdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Get the existing admin session
        HttpSession session = request.getSession(false);

        // Invalidate the session
        if (session != null) {
            session.invalidate();
        }

        // Prevent cached admin pages
        response.setHeader("Cache-Control",
                "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        // Redirect to Welcome CourseHub page
        response.sendRedirect(
                request.getContextPath() + "/index.jsp");
    }
}
