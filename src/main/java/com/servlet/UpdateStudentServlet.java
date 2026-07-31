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

@WebServlet("/UpdateStudentServlet")
public class UpdateStudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String father = request.getParameter("father");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String gender = request.getParameter("gender");
        String dob = request.getParameter("dob");
        String course = request.getParameter("course");
        String enrollment = request.getParameter("enrollment");
        String semester = request.getParameter("semester");
        String address = request.getParameter("address");

        Connection con = null;
        PreparedStatement ps = null;

        try {

            con = DBConnection.getConnection();

            String sql = "UPDATE students SET "
                    + "name=?,"
                    + "father_name=?,"
                    + "email=?,"
                    + "mobile=?,"
                    + "gender=?,"
                    + "dob=?,"
                    + "course=?,"
                    + "enrollment=?,"
                    + "semester=?,"
                    + "address=? "
                    + "WHERE id=?";

            ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, father);
            ps.setString(3, email);
            ps.setString(4, mobile);
            ps.setString(5, gender);
            ps.setString(6, dob);
            ps.setString(7, course);
            ps.setString(8, enrollment);
            ps.setString(9, semester);
            ps.setString(10, address);
            ps.setInt(11, Integer.parseInt(id));

            int i = ps.executeUpdate();

            if (i > 0) {

                response.sendRedirect("viewStudents.jsp");

            } else {

                response.getWriter().println("<h2>Student Update Failed</h2>");

            }

        } catch (Exception e) {

            e.printStackTrace();
            response.getWriter().println(e);

        } finally {

            try {

                if (ps != null)
                    ps.close();

                if (con != null)
                    con.close();

            } catch (Exception e) {

                e.printStackTrace();

            }

        }

    }

}