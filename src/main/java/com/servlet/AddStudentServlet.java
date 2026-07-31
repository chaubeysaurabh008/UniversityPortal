
package com.servlet;

import com.project.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;

import jakarta.servlet.http.*;


@WebServlet("/AddStudentServlet")
public class AddStudentServlet extends HttpServlet{

private static final long serialVersionUID = 1L;

protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws IOException{

String name=request.getParameter("name");
String email=request.getParameter("email");
String password=request.getParameter("password");
String course=request.getParameter("course");
String enrollment=request.getParameter("enrollment");

try{

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(

"insert into students(name,email,password,course,enrollment) values(?,?,?,?,?)");

ps.setString(1,name);
ps.setString(2,email);
ps.setString(3,password);
ps.setString(4,course);
ps.setString(5,enrollment);

ps.executeUpdate();

response.sendRedirect("viewStudents.jsp");

}catch(Exception e){

e.printStackTrace();

}

}

}