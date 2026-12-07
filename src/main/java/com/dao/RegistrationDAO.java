
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

import com.model.Registration;

public class RegistrationDAO {

    // Enroll Student In Course
    public boolean enrollCourse(int studentId, int courseId) {

        String query = "INSERT INTO registration "
                + "(student_id, course_id, registration_date) "
                + "VALUES (?, ?, ?)";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, studentId);
            ps.setInt(2, courseId);
            ps.setDate(3, new Date(System.currentTimeMillis()));

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // View Student Registrations
    public List<Registration> getRegistrations(int studentId) {

        List<Registration> list = new ArrayList<>();

        String query = "SELECT * FROM registration WHERE student_id=?";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, studentId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Registration r = new Registration();

                r.setRegistrationId(rs.getInt("registration_id"));
                r.setStudentId(rs.getInt("student_id"));
                r.setCourseId(rs.getInt("course_id"));
                r.setRegistrationDate(rs.getDate("registration_date"));

                list.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Delete Registration
    public boolean deleteRegistration(int registrationId, int studentId) {

        String query = "DELETE FROM registration "
                     + "WHERE registration_id=? AND student_id=?";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, registrationId);
            ps.setInt(2, studentId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get All Registrations for Admin Report
    public List<Registration> getAllRegistrations() {

        List<Registration> list = new ArrayList<>();

        String query =
            "SELECT r.registration_id, r.student_id, r.course_id, " +
            "r.registration_date, s.name, s.email, " +
            "c.course_name, c.duration, c.fees " +
            "FROM registration r " +
            "JOIN student s ON r.student_id = s.id " +
            "JOIN courses c ON r.course_id = c.course_id " +
            "ORDER BY r.registration_date DESC";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Registration r = new Registration();

                r.setRegistrationId(rs.getInt("registration_id"));
                r.setStudentId(rs.getInt("student_id"));
                r.setCourseId(rs.getInt("course_id"));
                r.setRegistrationDate(
                    rs.getDate("registration_date"));

                r.setStudentName(rs.getString("name"));
                r.setStudentEmail(rs.getString("email"));
                r.setCourseName(rs.getString("course_name"));
                r.setDuration(rs.getString("duration"));
                r.setFees(rs.getDouble("fees"));

                list.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

}
