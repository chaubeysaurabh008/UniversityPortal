<%@page import="java.sql.*"%>
<%@page import="com.project.DBConnection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Search Attendance</title>

<link rel="stylesheet" href="style.css">

</head>

<body>

<h2 align="center">Search Student Attendance</h2>

<form method="get" action="searchAttendance.jsp" align="center">

Enrollment Number :

<input type="text" name="enrollment" required>

<input type="submit" value="Search">

</form>

<br>

<table border="1" align="center" cellpadding="10">

<tr>

<th>ID</th>
<th>Enrollment No</th>
<th>Student Name</th>
<th>Course</th>
<th>Semester</th>
<th>Date</th>
<th>Status</th>

</tr>

<%

String enrollment=request.getParameter("enrollment");

if(enrollment!=null){

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(

"select * from attendance where enrollment_no=?"

);

ps.setString(1,enrollment);

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("enrollment_no")%></td>

<td><%=rs.getString("student_name")%></td>

<td><%=rs.getString("course")%></td>

<td><%=rs.getString("semester")%></td>

<td><%=rs.getDate("attendance_date")%></td>

<td><%=rs.getString("status")%></td>

</tr>

<%

}

con.close();

}

%>

</table>

<br>

<center>

<a href="attendance.jsp">⬅ Back</a>

</center>

</body>
</html>