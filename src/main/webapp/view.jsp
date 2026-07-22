<%@ page import="java.sql.*" %>

<html>
<head>
<style>

table{
    width:80%;
    margin:auto;
    border-collapse:collapse;
}

th,td{
    border:1px solid black;
    padding:10px;
    text-align:center;
}

th{
    background-color:red;
    color:white;
}

h1{
    text-align:center;
}

</style>
</head>

<body>

<h1>STUDENT DETAILS</h1>

<table>

<tr>
    <th>ID</th>
    <th>NAME</th>
    <th>EMAIL</th>
    <th>MOBILE</th>
</tr>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con =
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/university",
"root",
"Saurabh1");

Statement st = con.createStatement();

ResultSet rs =
st.executeQuery("select * from student");

while(rs.next()){
%>

<tr>
    <td><%= rs.getInt(1) %></td>
    <td><%= rs.getString(2) %></td>
    <td><%= rs.getString(3) %></td>
    <td><%= rs.getString(4) %></td>
</tr>

<%
}
%>

</table>

</body>
</html>