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

@WebServlet("/ResultServlet")
public class ResultServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String enrollment = request.getParameter("enrollment");
        String semester = request.getParameter("semester");

        int subject1 = Integer.parseInt(request.getParameter("subject1"));
        int subject2 = Integer.parseInt(request.getParameter("subject2"));
        int subject3 = Integer.parseInt(request.getParameter("subject3"));
        int subject4 = Integer.parseInt(request.getParameter("subject4"));
        int subject5 = Integer.parseInt(request.getParameter("subject5"));

        int total = subject1 + subject2 + subject3 + subject4 + subject5;

        double percentage = total / 5.0;

        Connection con = null;
        PreparedStatement ps = null;

        try {

            con = DBConnection.getConnection();

            String sql = "INSERT INTO results(enrollment,semester,subject1,subject2,subject3,subject4,subject5,total,percentage) VALUES(?,?,?,?,?,?,?,?,?)";

            ps = con.prepareStatement(sql);

            ps.setString(1, enrollment);
            ps.setString(2, semester);
            ps.setInt(3, subject1);
            ps.setInt(4, subject2);
            ps.setInt(5, subject3);
            ps.setInt(6, subject4);
            ps.setInt(7, subject5);
            ps.setInt(8, total);
            ps.setDouble(9, percentage);

            int i = ps.executeUpdate();

            if (i > 0) {

                response.sendRedirect("admin.jsp");

            } else {

                response.getWriter().println("<h2>Result Upload Failed</h2>");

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