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
<title>Search Student</title>

<style>

body{
    font-family:Arial;
    background:#f2f2f2;
}

.container{
    width:900px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px gray;
}

h2{
    color:#800000;
    text-align:center;
}

input[type=text]{
    width:70%;
    padding:12px;
    border:1px solid gray;
    border-radius:5px;
}

button{
    padding:12px 20px;
    background:#800000;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

button:hover{
    background:#a00000;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:25px;
}

th,td{
    border:1px solid #ddd;
    padding:10px;
}

th{
    background:#800000;
    color:white;
}

.back{
    display:inline-block;
    margin-top:20px;
    text-decoration:none;
    color:#800000;
    font-weight:bold;
}

</style>

</head>

<body>

<div class="container">

<h2>Search Student</h2>

<form method="get">

<input
type="text"
name="enrollment"
placeholder="Enter Enrollment Number"
required>

<button type="submit">
Search
</button>

</form>

<%

String enrollment=request.getParameter("enrollment");

if(enrollment!=null){

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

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
<th>Name</th>
<td><%=rs.getString("name")%></td>
</tr>

<tr>
<th>Father Name</th>
<td><%=rs.getString("father_name")%></td>
</tr>

<tr>
<th>Email</th>
<td><%=rs.getString("email")%></td>
</tr>

<tr>
<th>Mobile</th>
<td><%=rs.getString("mobile")%></td>
</tr>

<tr>
<th>Course</th>
<td><%=rs.getString("course")%></td>
</tr>

<tr>
<th>Enrollment</th>
<td><%=rs.getString("enrollment")%></td>
</tr>

<tr>
<th>Semester</th>
<td><%=rs.getString("semester")%></td>
</tr>

<tr>
<th>Address</th>
<td><%=rs.getString("address")%></td>
</tr>

</table>

<%

}else{

out.println("<h3 style='color:red;text-align:center;'>Student Not Found</h3>");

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

}

%>

<a href="admin.jsp" class="back">⬅ Back to Dashboard</a>

</div>

</body>
</html>