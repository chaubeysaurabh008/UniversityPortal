package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.project.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ChangePasswordServlet")
public class ChangePasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session=request.getSession();

        String email=(String)session.getAttribute("email");

        String oldPassword=request.getParameter("oldPassword");
        String newPassword=request.getParameter("newPassword");
        String confirmPassword=request.getParameter("confirmPassword");

        if(!newPassword.equals(confirmPassword)){

            response.getWriter().println("<h2>New Password and Confirm Password do not match.</h2>");
            return;

        }

        try{

            Connection con=DBConnection.getConnection();

            PreparedStatement ps=con.prepareStatement(
            "SELECT * FROM students WHERE email=? AND password=?");

            ps.setString(1,email);
            ps.setString(2,oldPassword);

            ResultSet rs=ps.executeQuery();

            if(rs.next()){

                PreparedStatement update=con.prepareStatement(
                "UPDATE students SET password=? WHERE email=?");

                update.setString(1,newPassword);
                update.setString(2,email);

                int i=update.executeUpdate();

                if(i>0){

                    response.getWriter().println("<h2>Password Changed Successfully.</h2>");
                    response.getWriter().println("<a href='studentDashboard.jsp'>Go Back</a>");

                }

                update.close();

            }else{

                response.getWriter().println("<h2>Old Password is Incorrect.</h2>");

            }

            rs.close();
            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

    }

}