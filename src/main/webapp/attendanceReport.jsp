<%@page import="java.sql.*"%>
<%@page import="com.project.DBConnection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Attendance Report</title>

<link rel="stylesheet" href="style.css">

<style>

table{
    width:95%;
    margin:auto;
    border-collapse:collapse;
}

th{
    background:#800000;
    color:white;
}

th,td{
    border:1px solid gray;
    padding:10px;
    text-align:center;
}

.present{
    color:green;
    font-weight:bold;
}

.absent{
    color:red;
    font-weight:bold;
}

.summary{
    width:95%;
    margin:20px auto;
    background:#f2f2f2;
    padding:15px;
    border-radius:8px;
    font-size:18px;
}

.printBtn{
    display:block;
    width:180px;
    margin:20px auto;
    padding:12px;
    background:#800000;
    color:white;
    text-align:center;
    text-decoration:none;
    border-radius:6px;
}

</style>

</head>

<body>

<h2 align="center">Attendance Report</h2>

<%

Connection con = DBConnection.getConnection();

Statement st = con.createStatement();

ResultSet rs = st.executeQuery("select * from attendance");

int total=0;
int present=0;
int absent=0;

%>

<table>

<tr>

<th>ID</th>
<th>Enrollment</th>
<th>Name</th>
<th>Course</th>
<th>Semester</th>
<th>Date</th>
<th>Status</th>

</tr>

<%

while(rs.next()){

total++;

String status=rs.getString("status");

if(status.equalsIgnoreCase("Present"))
present++;

else
absent++;

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("enrollment_no")%></td>

<td><%=rs.getString("student_name")%></td>

<td><%=rs.getString("course")%></td>

<td><%=rs.getString("semester")%></td>

<td><%=rs.getDate("attendance_date")%></td>

<td class="<%=status.equalsIgnoreCase("Present")?"present":"absent"%>">

<%=status%>

</td>

</tr>

<%

}

double percentage=0;

if(total>0){

percentage=((double)present/total)*100;

}

con.close();

%>

</table>

<div class="summary">

<b>Total Records :</b> <%=total%><br><br>

<b>Total Present :</b> <%=present%><br><br>

<b>Total Absent :</b> <%=absent%><br><br>

<b>Attendance Percentage :</b>

<%=String.format("%.2f",percentage)%> %

</div>

<a href="#" onclick="window.print()" class="printBtn">

Print Report

</a>

<br>

<center>

<a href="attendance.jsp">

⬅ Back

</a>

</center>

</body>

</html>