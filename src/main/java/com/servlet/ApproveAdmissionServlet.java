package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.project.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ApproveAdmissionServlet")
public class ApproveAdmissionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        Connection con = null;
        PreparedStatement ps1 = null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            ps1 = con.prepareStatement(
                    "SELECT * FROM admissions WHERE id=?");

            ps1.setInt(1, id);

            rs = ps1.executeQuery();

            if (rs.next()) {

                String name = rs.getString("full_name");
                String father = rs.getString("father_name");
                String email = rs.getString("email");
                String mobile = rs.getString("mobile");
                String gender = rs.getString("gender");
                String dob = rs.getString("dob");
                String course = rs.getString("course");
                String address = rs.getString("address");

                String enrollment = "BBD" + (100000 + id);

                String password = "12345";

                ps2 = con.prepareStatement(

                        "INSERT INTO students(name,father_name,email,mobile,gender,dob,course,enrollment,semester,password,address) VALUES(?,?,?,?,?,?,?,?,?,?,?)");

                ps2.setString(1, name);
                ps2.setString(2, father);
                ps2.setString(3, email);
                ps2.setString(4, mobile);
                ps2.setString(5, gender);
                ps2.setString(6, dob);
                ps2.setString(7, course);
                ps2.setString(8, enrollment);
                ps2.setString(9, "1");
                ps2.setString(10, password);
                ps2.setString(11, address);

                ps2.executeUpdate();

                ps3 = con.prepareStatement(
                        "UPDATE admissions SET status='Approved' WHERE id=?");

                ps3.setInt(1, id);

                ps3.executeUpdate();

            }

            response.sendRedirect("viewAdmissions.jsp");

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(e);

        } finally {

            try {

                if (rs != null)
                    rs.close();

                if (ps1 != null)
                    ps1.close();

                if (ps2 != null)
                    ps2.close();

                if (ps3 != null)
                    ps3.close();

                if (con != null)
                    con.close();

            } catch (Exception e) {

                e.printStackTrace();

            }

        }

    }

}