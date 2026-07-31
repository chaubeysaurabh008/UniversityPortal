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
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String role = request.getParameter("role");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            if (role.equalsIgnoreCase("admin")) {

                String sql = "SELECT * FROM admin WHERE username=? AND password=?";

                ps = con.prepareStatement(sql);
                ps.setString(1, username);
                ps.setString(2, password);

                rs = ps.executeQuery();

                if (rs.next()) {

                    HttpSession session = request.getSession();

                    session.setAttribute("admin", rs.getString("username"));

                    response.sendRedirect("admin.jsp");

                } else {

                    response.getWriter().println("<h2>Invalid Admin Username or Password</h2>");

                }

            } else if (role.equalsIgnoreCase("student")) {

                String sql = "SELECT * FROM students WHERE email=? AND password=?";

                ps = con.prepareStatement(sql);

                ps.setString(1, username);
                ps.setString(2, password);

                rs = ps.executeQuery();

                if (rs.next()) {

                    HttpSession session = request.getSession();

                    session.setAttribute("studentId", rs.getInt("id"));
                    session.setAttribute("studentName", rs.getString("name"));
                    session.setAttribute("email", rs.getString("email"));
                    session.setAttribute("course", rs.getString("course"));
                    session.setAttribute("enrollment", rs.getString("enrollment"));
                    session.setAttribute("semester", rs.getString("semester"));

                    response.sendRedirect("studentDashboard.jsp");

                } else {

                    response.getWriter().println("<h2>Invalid Student Email or Password</h2>");

                }

            } else {

                response.getWriter().println("<h2>Invalid Role Selected</h2>");

            }

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println("<h2>" + e.getMessage() + "</h2>");

        } finally {

            try {

                if (rs != null)
                    rs.close();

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