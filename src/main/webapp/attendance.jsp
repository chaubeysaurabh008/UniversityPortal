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
<style>

body{
    font-family:Arial,sans-serif;
    background:#f4f4f4;
    margin:0;
}

.header{
    background:#d60000;
    color:white;
    text-align:center;
    padding:20px;
}

.container{
    text-align:center;
    margin-top:40px;
}

.btn{
    display:inline-block;
    width:220px;
    padding:15px;
    margin:15px;
    background:#800000;
    color:white;
    text-decoration:none;
    border-radius:8px;
    font-size:18px;
    font-weight:bold;
    transition:0.3s;
}

.btn:hover{
    background:#a00000;
    transform:scale(1.05);
}

</style>
<meta charset="UTF-8">
<title>Attendance Management</title>

<link rel="stylesheet" href="style.css">

</head>

<body>

<h1 align="center">Attendance Management</h1>

<div align="center">

<a href="markAttendance.jsp" class="btn">
Mark Attendance
</a>

<a href="viewAttendance.jsp" class="btn">
View Attendance
</a>

<a href="searchAttendance.jsp" class="btn">
Search Attendance
</a>

<a href="attendanceReport.jsp" class="btn">
Attendance Report
</a>

<br><br>

<a href="admin.jsp" class="btn">
Back to Dashboard
</a>

</div>

</body>
</html>