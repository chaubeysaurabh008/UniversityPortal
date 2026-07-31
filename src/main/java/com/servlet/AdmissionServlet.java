package com.servlet;

import com.project.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdmissionServlet")
public class AdmissionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String fatherName = request.getParameter("fatherName");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String gender = request.getParameter("gender");
        String dob = request.getParameter("dob");
        String course = request.getParameter("course");
        String address = request.getParameter("address");

        Connection con = null;
        PreparedStatement ps = null;

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                response.getWriter().println("Database Connection Failed");
                return;
            }

            String sql =
                    "INSERT INTO admissions(full_name,father_name,email,mobile,gender,dob,course,address,status) VALUES(?,?,?,?,?,?,?,?,?)";

            ps = con.prepareStatement(sql);

            ps.setString(1, fullName);
            ps.setString(2, fatherName);
            ps.setString(3, email);
            ps.setString(4, mobile);
            ps.setString(5, gender);
            ps.setString(6, dob);
            ps.setString(7, course);
            ps.setString(8, address);
            ps.setString(9, "Pending");

            int i = ps.executeUpdate();

            System.out.println("Admission Insert = " + i);

            if (i > 0) {

                response.sendRedirect("success.jsp");

            } else {

                response.getWriter().println("Admission Failed");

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