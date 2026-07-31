<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
String admin=(String)session.getAttribute("admin");

if(admin==null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Mark Attendance</title>

<link rel="stylesheet" href="style.css">

</head>

<body>

<h2 align="center">Mark Attendance</h2>

<form action="AttendanceServlet" method="post">

<table align="center">

<tr>
<td>Enrollment No</td>
<td><input type="text" name="enrollment" required></td>
</tr>

<tr>
<td>Student Name</td>
<td><input type="text" name="name" required></td>
</tr>

<tr>
<td>Course</td>
<td><input type="text" name="course" required></td>
</tr>

<tr>
<td>Semester</td>
<td><input type="text" name="semester" required></td>
</tr>

<tr>
<td>Date</td>
<td><input type="date" name="date" required></td>
</tr>

<tr>
<td>Status</td>
<td>
<select name="status">
<option>Present</option>
<option>Absent</option>
</select>
</td>
</tr>

<tr>
<td colspan="2" align="center">
<input type="submit" value="Save Attendance">
</td>
</tr>

</table>

</form>

<br>

<center>

<a href="attendance.jsp">Back</a>

</center>

</body>
</html>