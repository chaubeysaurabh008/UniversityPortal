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
import jakarta.servlet.http.HttpSession;

@WebServlet("/NoticeServlet")
public class NoticeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session == null || session.getAttribute("admin") == null){
            response.sendRedirect("login.jsp");
            return;
        }

        String notice = request.getParameter("notice");

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO notice(message) VALUES(?)");

            ps.setString(1, notice);

            int i = ps.executeUpdate();

            ps.close();
            con.close();

            if(i > 0){
                response.sendRedirect("viewNotice.jsp?success=1");
            }else{
                response.sendRedirect("notice.jsp?error=1");
            }

        } catch(Exception e){

            e.printStackTrace();
            response.sendRedirect("notice.jsp?error=1");

        }

    }

}