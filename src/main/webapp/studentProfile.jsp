<%@ page import="java.sql.*" %>
<%@ page import="com.project.DBConnection" %>

<%
String studentName=(String)session.getAttribute("studentName");
String enrollment=(String)session.getAttribute("enrollment");

if(studentName==null){
    response.sendRedirect("login.jsp");
    return;
}

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Student Profile</title>

<link rel="stylesheet" href="style.css">

<style>

.profile{

width:800px;
margin:40px auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px gray;

}

.profile h2{

text-align:center;
color:maroon;
margin-bottom:25px;

}

table{

width:100%;
border-collapse:collapse;

}

table td{

padding:12px;
border:1px solid #ddd;

}

th{

background:maroon;
color:white;
padding:12px;

}

.btn{

display:inline-block;
margin-top:20px;
padding:12px 25px;
background:maroon;
color:white;
text-decoration:none;
border-radius:5px;

}

.btn:hover{

background:#a00000;

}

</style>

</head>

<body>

<header>

<h1>BABU BANARASI DAS UNIVERSITY</h1>

</header>

<div class="profile">

<h2>Student Profile</h2>

<%

try{

con=DBConnection.getConnection();

ps=con.prepareStatement(
"SELECT * FROM students WHERE enrollment=?");

ps.setString(1,enrollment);

rs=ps.executeQuery();

if(rs.next()){

%>

<table>

<tr>

<th colspan="2">

Student Information

</th>

</tr>

<tr>

<td><b>Name</b></td>

<td><%=rs.getString("name")%></td>

</tr>

<tr>

<td><b>Father Name</b></td>

<td><%=rs.getString("father_name")%></td>

</tr>

<tr>

<td><b>Email</b></td>

<td><%=rs.getString("email")%></td>

</tr>

<tr>

<td><b>Mobile</b></td>

<td><%=rs.getString("mobile")%></td>

</tr>

<tr>

<td><b>Gender</b></td>

<td><%=rs.getString("gender")%></td>

</tr>

<tr>

<td><b>Date of Birth</b></td>

<td><%=rs.getString("dob")%></td>

</tr>

<tr>

<td><b>Course</b></td>

<td><%=rs.getString("course")%></td>

</tr>

<tr>

<td><b>Enrollment</b></td>

<td><%=rs.getString("enrollment")%></td>

</tr>

<tr>

<td><b>Semester</b></td>

<td><%=rs.getString("semester")%></td>

</tr>

<tr>

<td><b>Address</b></td>

<td><%=rs.getString("address")%></td>

</tr>

</table>

<%

}

}catch(Exception e){

out.println(e);

}finally{

try{

if(rs!=null)rs.close();
if(ps!=null)ps.close();
if(con!=null)con.close();

}catch(Exception ex){}

}

%>

<center>

<a href="studentDashboard.jsp" class="btn">

Back to Dashboard

</a>

</center>

</div>

</body>

</html>