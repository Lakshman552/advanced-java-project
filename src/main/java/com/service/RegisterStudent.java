
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.StudentDAO;
import com.model.Student;

@WebServlet("/RegisterStudent")
public class RegisterStudent extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String mobile = request.getParameter("mobile");
        String department = request.getParameter("department");

        if (name == null || email == null ||
            password == null || mobile == null ||
            department == null) {

            request.setAttribute("message", "All fields are required.");
            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
            return;
        }

        name = name.trim();
        email = email.trim().toLowerCase();
        mobile = mobile.trim();
        department = department.trim();

        if (name.isEmpty() || department.isEmpty()
                || !email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$") 
                || !mobile.matches("[0-9]{10}")
                || password.length() < 6) {

            request.setAttribute("message",
                    "Please enter valid details. Password must contain at least 6 characters.");

            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
            return;
        }

        StudentDAO dao = new StudentDAO();

        if (dao.emailExists(email)) {

            request.setAttribute("message",
                    "Email already registered. Please login.");

            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
            return;
        }

        Student student = new Student();

        student.setName(name);
        student.setEmail(email);
        student.setPassword(password);
        student.setMobile(mobile);
        student.setDepartment(department);

        boolean result = dao.saveStudent(student);

        if (result) {

            request.setAttribute("message",
                    "Registration Successful! Please Login.");

            request.getRequestDispatcher("login.jsp")
                   .forward(request, response);

        } else {

            request.setAttribute("message",
                    "Registration Failed! Please try again.");

            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
        }
    }
}
