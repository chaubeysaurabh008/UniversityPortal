package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AttendanceServlet")
public class AttendanceServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String enrollment = request.getParameter("enrollment");
        String name = request.getParameter("name");
        String course = request.getParameter("course");
        String semester = request.getParameter("semester");
        String date = request.getParameter("date");
        String status = request.getParameter("status");

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO attendance(enrollment_no,student_name,course,semester,attendance_date,status) VALUES(?,?,?,?,?,?)");

            ps.setString(1, enrollment);
            ps.setString(2, name);
            ps.setString(3, course);
            ps.setString(4, semester);
            ps.setString(5, date);
            ps.setString(6, status);

            int i = ps.executeUpdate();

            if (i > 0) {
                response.sendRedirect("attendance.jsp?msg=Attendance Saved Successfully");
            } else {
                response.sendRedirect("attendance.jsp?msg=Failed");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}