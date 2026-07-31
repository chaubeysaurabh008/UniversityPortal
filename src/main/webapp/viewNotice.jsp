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

<title>View Notices</title>

<link rel="stylesheet" href="style.css">

<style>

.container{

width:900px;
margin:40px auto;

}

table{

width:100%;
border-collapse:collapse;
background:white;

}

th{

background:maroon;
color:white;
padding:12px;

}

td{

padding:12px;
border:1px solid #ddd;

}

h2{

text-align:center;
color:maroon;
margin-bottom:20px;

}

</style>

</head>

<body>

<div class="container">

<h2>Notice Board</h2>

<table>

<tr>

<th>ID</th>
<th>Notice</th>
<th>Date</th>

</tr>

<%

try{

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"SELECT * FROM notice ORDER BY posted_date DESC");

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("message")%></td>

<td><%=rs.getTimestamp("posted_date")%></td>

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