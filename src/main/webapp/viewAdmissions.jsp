<%@ page import="java.sql.*" %>
<%@ page import="com.project.DBConnection" %>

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
<title>Admission Requests</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial;
}

body{
background:#f4f4f4;
}

.header{

background:#800000;
color:white;
padding:20px;

}

.container{

width:95%;
margin:30px auto;

}

table{

width:100%;
border-collapse:collapse;
background:white;

}

table th{

background:#800000;
color:white;
padding:12px;

}

table td{

padding:10px;
text-align:center;
border:1px solid #ddd;

}

tr:nth-child(even){

background:#f9f9f9;

}

.btn{

padding:8px 15px;
background:green;
color:white;
text-decoration:none;
border-radius:5px;

}

.btn:hover{

background:darkgreen;

}

.back{

display:inline-block;
margin-bottom:20px;
padding:10px 18px;
background:#800000;
color:white;
text-decoration:none;
border-radius:5px;

}

.back:hover{

background:#a00000;

}

</style>

</head>

<body>

<div class="header">

<h1>BBD University - Admission Requests</h1>

</div>

<div class="container">

<a href="admin.jsp" class="back">⬅ Back to Dashboard</a>

<table>

<tr>

<th>ID</th>
<th>Name</th>
<th>Father Name</th>
<th>Email</th>
<th>Mobile</th>
<th>Gender</th>
<th>DOB</th>
<th>Course</th>
<th>Status</th>
<th>Action</th>

</tr>

<%

try{

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement("SELECT * FROM admissions");

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("full_name")%></td>

<td><%=rs.getString("father_name")%></td>

<td><%=rs.getString("email")%></td>

<td><%=rs.getString("mobile")%></td>

<td><%=rs.getString("gender")%></td>

<td><%=rs.getString("dob")%></td>

<td><%=rs.getString("course")%></td>

<td><%=rs.getString("status")%></td>

<td>

<a class="btn"
href="ApproveAdmissionServlet?id=<%=rs.getInt("id")%>">

Approve

</a>

</td>

</tr>

<%

}

rs.close();
ps.close();
con.close();

}catch(Exception e){

out.println(e);

}

%>

</table>

</div>

</body>
</html>