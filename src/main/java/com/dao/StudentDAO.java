
package com.dao;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.List;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.Student;

public class StudentDAO {

    // Student Registration
    public boolean saveStudent(Student student) {

        String query = "INSERT INTO student "
                + "(name, email, password, mobile, department) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, student.getName());
            ps.setString(2, student.getEmail());
            ps.setString(3, student.getPassword());
            ps.setString(4, student.getMobile());
            ps.setString(5, student.getDepartment());

            int count = ps.executeUpdate();

            return count > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Student Login
    public Student login(String email, String password) {

        Student student = null;

        String query = "SELECT * FROM student "
                + "WHERE email = ? AND password = ?";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                student = new Student();

                student.setId(rs.getInt("id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setPassword(rs.getString("password"));
                student.setMobile(rs.getString("mobile"));
                student.setDepartment(rs.getString("department"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return student;
    }

    // Get All Students for Admin
    public List<Student> getAllStudents() {

        List<Student> students = new ArrayList<>();

        String query = "SELECT id, name, email, mobile, department FROM student";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Student student = new Student();

                student.setId(rs.getInt("id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setMobile(rs.getString("mobile"));
                student.setDepartment(rs.getString("department"));

                students.add(student);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return students;
    }

    // Get Student By ID
    public Student getStudentById(int id) {

        Student student = null;

        String query = "SELECT id, name, email, mobile, department "
                     + "FROM student WHERE id=?";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                student = new Student();

                student.setId(rs.getInt("id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setMobile(rs.getString("mobile"));
                student.setDepartment(rs.getString("department"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return student;
    }

    // Update Student Details
    public boolean updateStudent(Student student) {

        String query = "UPDATE student SET name=?, email=?, "
                     + "mobile=?, department=? WHERE id=?";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, student.getName());
            ps.setString(2, student.getEmail());
            ps.setString(3, student.getMobile());
            ps.setString(4, student.getDepartment());
            ps.setInt(5, student.getId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

public boolean emailExists(String email) {

    String query = "SELECT id FROM student WHERE email=?";

    try (Connection con = ConnectionManager.getConnection();
         PreparedStatement ps = con.prepareStatement(query)) {

        ps.setString(1, email);

        try (ResultSet rs = ps.executeQuery()) {

            return rs.next();

        }

    } catch (Exception e) {

        e.printStackTrace();

    }

    return false;
}
public boolean deleteStudent(int id) {

    Connection con = null;

    try {

        con = ConnectionManager.getConnection();
        con.setAutoCommit(false);

        String registrationSQL =
            "DELETE FROM registration WHERE student_id=?";

        try (PreparedStatement ps =
                con.prepareStatement(registrationSQL)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }

        String studentSQL =
            "DELETE FROM student WHERE id=?";

        try (PreparedStatement ps =
                con.prepareStatement(studentSQL)) {

            ps.setInt(1, id);

            int result = ps.executeUpdate();

            if (result > 0) {
                con.commit();
                return true;
            }

            con.rollback();
            return false;

        }

    } catch (Exception e) {

        try {
            if (con != null) con.rollback();
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        e.printStackTrace();
        return false;

    } finally {

        try {
            if (con != null) con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

}
