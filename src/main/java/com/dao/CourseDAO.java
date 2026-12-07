
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Course;

public class CourseDAO {

    // Display All Courses
    public List<Course> getAllCourses() {

        List<Course> courses = new ArrayList<>();

        String query = "SELECT * FROM courses";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Course course = new Course();

                course.setCourseId(rs.getInt("course_id"));
                course.setCourseName(rs.getString("course_name"));
                course.setDuration(rs.getString("duration"));
                course.setFees(rs.getDouble("fees"));

                courses.add(course);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return courses;
    }

    // Get Course By ID
    public Course getCourseById(int courseId) {

        Course course = null;

        String query = "SELECT * FROM courses WHERE course_id=?";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, courseId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                course = new Course();

                course.setCourseId(rs.getInt("course_id"));
                course.setCourseName(rs.getString("course_name"));
                course.setDuration(rs.getString("duration"));
                course.setFees(rs.getDouble("fees"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return course;
    }
    public boolean addCourse(Course course) {

        String query = "INSERT INTO courses (course_name, duration, fees) VALUES (?, ?, ?)";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, course.getCourseName());
            ps.setString(2, course.getDuration());
            ps.setDouble(3, course.getFees());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
 // Update Existing Course
    public boolean updateCourse(Course course) {

        String query = "UPDATE courses SET course_name=?, duration=?, fees=? WHERE course_id=?";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, course.getCourseName());
            ps.setString(2, course.getDuration());
            ps.setDouble(3, course.getFees());
            ps.setInt(4, course.getCourseId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Delete Course
    public boolean deleteCourse(int courseId) {

        String query = "DELETE FROM courses WHERE course_id=?";

        try (Connection con = ConnectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, courseId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

}
