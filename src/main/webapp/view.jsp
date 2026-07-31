<%@ page import="java.sql.*" %>
<%@ page import="com.project.DBConnection" %>

<%
String admin = (String)session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>View Students</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial;
}

body{
background:#f2f2f2;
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

th{
background:#800000;
color:white;
padding:12px;
}

td{
padding:10px;
text-align:center;
border:1px solid #ddd;
}

tr:nth-child(even){
background:#f8f8f8;
}

.btn{
padding:8px 15px;
text-decoration:none;
border-radius:5px;
color:white;
}

.edit{
background:#2196F3;
}

.delete{
background:red;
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

</style>

</head>

<body>

<div class="header">

<h1>Student Details</h1>

</div>

<div class="container">

<a href="admin.jsp" class="back">Back</a>

<table>

<tr>

<th>ID</th>
<th>Name</th>
<th>Enrollment</th>
<th>Email</th>
<th>Course</th>
<th>Semester</th>
<th>Edit</th>
<th>Delete</th>

</tr>

<%

try{

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement("SELECT * FROM students");

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("name")%></td>

<td><%=rs.getString("enrollment")%></td>

<td><%=rs.getString("email")%></td>

<td><%=rs.getString("course")%></td>

<td><%=rs.getString("semester")%></td>

<td>

<a class="btn edit"
href="editStudent.jsp?id=<%=rs.getInt("id")%>">

Edit

</a>

</td>

<td>

<a class="btn delete"
href="DeleteServlet?id=<%=rs.getInt("id")%>">

Delete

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