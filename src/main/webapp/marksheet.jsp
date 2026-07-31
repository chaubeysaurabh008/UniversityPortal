<%@ page import="java.sql.*" %>
<%@ page import="com.project.DBConnection" %>

<%
String admin = (String)session.getAttribute("admin");
String student = (String)session.getAttribute("studentName");

if(admin==null && student==null){
    response.sendRedirect("login.jsp");
    return;
}

String enrollment = request.getParameter("enrollment");

if(enrollment==null && student!=null){
    enrollment=(String)session.getAttribute("enrollment");
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>BBD University Marksheet</title>

<style>

body{
    font-family:Arial;
    background:#f2f2f2;
}

.container{
    width:900px;
    margin:30px auto;
    background:white;
    padding:30px;
    border:2px solid #800000;
}

.header{
    text-align:center;
    border-bottom:2px solid #800000;
    padding-bottom:15px;
    margin-bottom:20px;
}

.header h1{
    color:#800000;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

th,td{
    border:1px solid black;
    padding:10px;
    text-align:center;
}

th{
    background:#800000;
    color:white;
}

.info td{
    text-align:left;
}

.printBtn{
    margin-top:20px;
    padding:12px 20px;
    background:#800000;
    color:white;
    border:none;
    cursor:pointer;
    border-radius:5px;
}

.backBtn{
    margin-top:20px;
    padding:12px 20px;
    background:#444;
    color:white;
    text-decoration:none;
    border-radius:5px;
    margin-left:10px;
}

@media print{

.printBtn,
.backBtn{
display:none;
}

body{
background:white;
}

.container{
border:none;
box-shadow:none;
}

}

</style>

</head>

<body>

<div class="container">

<div class="header">

<h1>Babu Banarasi Das University</h1>

<h3>Official Student Marksheet</h3>

</div>

<%

Connection con=null;
PreparedStatement ps1=null;
PreparedStatement ps2=null;
ResultSet rs1=null;
ResultSet rs2=null;

try{

con=DBConnection.getConnection();

ps1=con.prepareStatement(
"SELECT * FROM students WHERE enrollment=?");

ps1.setString(1,enrollment);

rs1=ps1.executeQuery();

if(rs1.next()){

%>

<table class="info">

<tr>

<td><b>Name :</b> <%=rs1.getString("name")%></td>

<td><b>Enrollment :</b> <%=rs1.getString("enrollment")%></td>

</tr>

<tr>

<td><b>Course :</b> <%=rs1.getString("course")%></td>

<td><b>Semester :</b> <%=rs1.getString("semester")%></td>

</tr>

</table>

<%

}

ps2=con.prepareStatement(
"SELECT * FROM results WHERE enrollment=?");

ps2.setString(1,enrollment);

rs2=ps2.executeQuery();

%>

<table>

<tr>

<th>Subject 1</th>
<th>Subject 2</th>
<th>Subject 3</th>
<th>Subject 4</th>
<th>Subject 5</th>
<th>Total</th>
<th>Percentage</th>
<th>Status</th>

</tr>

<%

while(rs2.next()){

double per=rs2.getDouble("percentage");

String status=per>=40 ? "PASS" : "FAIL";

%>

<tr>

<td><%=rs2.getInt("subject1")%></td>
<td><%=rs2.getInt("subject2")%></td>
<td><%=rs2.getInt("subject3")%></td>
<td><%=rs2.getInt("subject4")%></td>
<td><%=rs2.getInt("subject5")%></td>
<td><%=rs2.getInt("total")%></td>
<td><%=String.format("%.2f",per)%>%</td>
<td><%=status%></td>

</tr>

<%

}

}catch(Exception e){

out.println(e);

}finally{

try{

if(rs1!=null)rs1.close();
if(rs2!=null)rs2.close();
if(ps1!=null)ps1.close();
if(ps2!=null)ps2.close();
if(con!=null)con.close();

}catch(Exception ex){}

}

%>

</table>

<button class="printBtn" onclick="window.print()">
🖨 Print Marksheet
</button>

<%
if(admin!=null){
%>

<a href="admin.jsp" class="backBtn">
Back to Dashboard
</a>

<%
}else{
%>

<a href="studentDashboard.jsp" class="backBtn">
Back to Dashboard
</a>

<%
}
%>

</div>

</body>
</html>