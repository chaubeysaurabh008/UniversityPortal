<%@ page import="java.sql.*" %>
<%@ page import="com.project.DBConnection" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>View Students</title>

<style>

body{
font-family:Arial;
background:#f2f2f2;
}

.container{
width:1100px;
margin:40px auto;
background:white;
padding:20px;
box-shadow:0 0 10px gray;
}

table{
width:100%;
border-collapse:collapse;
}

th,td{
border:1px solid #ccc;
padding:10px;
text-align:center;
}

th{
background:#c00000;
color:white;
}

a{
text-decoration:none;
padding:8px 12px;
background:red;
color:white;
border-radius:5px;
}

</style>

</head>

<body>

<div class="container">

<h2 align="center">Student List</h2>

<table>

<tr>

<th>ID</th>

<th>Name</th>

<th>Email</th>

<th>Course</th>

<th>Enrollment</th>

<th>Edit</th>

<th>Delete</th>

</tr>

<%

try{

Connection con=DBConnection.getConnection();

PreparedStatement ps=
con.prepareStatement("select * from students");

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("name")%></td>

<td><%=rs.getString("email")%></td>

<td><%=rs.getString("course")%></td>

<td><%=rs.getString("enrollment")%></td>

<td>

<a href="editStudent.jsp?id=<%=rs.getInt("id")%>">

Edit

</a>

</td>

<td>

<a href="DeleteStudentServlet?id=<%=rs.getInt("id")%>">

Delete

</a>

</td>

</tr>

<%

}

con.close();

}catch(Exception e){

out.println(e);

}

%>

</table>

</div>

</body>

</html>