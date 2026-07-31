<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.project.DBConnection" %>

<%
String studentName = (String) session.getAttribute("studentName");

if(studentName == null){
    response.sendRedirect("login.jsp");
    return;
}

String email = (String) session.getAttribute("email");
String course = (String) session.getAttribute("course");
String enrollment = (String) session.getAttribute("enrollment");
String semester = (String) session.getAttribute("semester");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Student Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    background:#f5f5f5;
}

.header{
    background:#800000;
    color:white;
    padding:20px 40px;
    overflow:hidden;
}

.header h1{
    float:left;
}

.header p{
    float:right;
    margin-top:8px;
    font-size:18px;
}

.container{
    width:90%;
    max-width:1000px;
    margin:40px auto;
}

.card{
    background:white;
    border-radius:10px;
    padding:30px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
}

.card h2{
    color:#800000;
    text-align:center;
    margin-bottom:20px;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-bottom:25px;
}

table th{
    background:#800000;
    color:white;
    padding:12px;
}

table td{
    border:1px solid #ddd;
    padding:12px;
}

.profile td:first-child{
    background:#f8f8f8;
    font-weight:bold;
    width:30%;
}

.notice-title{
    margin:25px 0 15px;
    color:#800000;
}

.buttons{
    text-align:center;
    margin-top:25px;
}

.btn{
    display:inline-block;
    padding:12px 20px;
    margin:8px;
    background:#800000;
    color:white;
    text-decoration:none;
    border-radius:5px;
    transition:0.3s;
}

.btn:hover{
    background:#a00000;
}

.footer{
    background:#800000;
    color:white;
    text-align:center;
    padding:15px;
    margin-top:40px;
}

@media(max-width:768px){

.header h1,
.header p{
    float:none;
    text-align:center;
}

.btn{
    display:block;
    width:100%;
}

}

</style>

</head>

<body>

<div class="header">

<h1>BBD University Student Dashboard</h1>

<p>Welcome, <%=studentName%></p>

</div>

<div class="container">

<div class="card">

<h2>Student Profile</h2>

<table class="profile">

<tr>
<td>Name</td>
<td><%=studentName%></td>
</tr>

<tr>
<td>Email</td>
<td><%=email%></td>
</tr>

<tr>
<td>Course</td>
<td><%=course%></td>
</tr>

<tr>
<td>Enrollment</td>
<td><%=enrollment%></td>
</tr>

<tr>
<td>Semester</td>
<td><%=semester%></td>
</tr>

</table>

<h2 class="notice-title">📢 Latest Notices</h2>

<table>

<tr>
<th>Notice</th>
<th>Date</th>
</tr>

<%

try{

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM notice ORDER BY posted_date DESC LIMIT 5");

ResultSet rs = ps.executeQuery();

boolean found=false;

while(rs.next()){

found=true;

%>

<tr>

<td><%=rs.getString("message")%></td>

<td><%=rs.getTimestamp("posted_date")%></td>

</tr>

<%

}

if(!found){
%>

<tr>

<td colspan="2" style="text-align:center;">
No notices available.
</td>

</tr>

<%
}

rs.close();
ps.close();
con.close();

}catch(Exception e){
%>

<tr>

<td colspan="2" style="text-align:center;color:red;">
Unable to load notices.
</td>

</tr>

<%
}
%>

</table>

<div class="buttons">

<a href="studentProfile.jsp" class="btn">
My Profile
</a>

<a href="result.jsp" class="btn">
View Result
</a>

<a href="marksheet.jsp?enrollment=<%=enrollment%>" class="btn">
Print Marksheet
</a>

<a href="changePassword.jsp" class="btn">
Change Password
</a>

<a href="LogoutServlet" class="btn">
Logout
</a>

</div>

</div>

</div>

<div class="footer">

<h3>BBD University Portal</h3>

<p>© 2026 All Rights Reserved</p>

</div>

</body>
</html>