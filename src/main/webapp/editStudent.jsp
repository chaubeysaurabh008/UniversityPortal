<%@ page import="java.sql.*"%>
<%@ page import="com.project.DBConnection"%>

<%
String admin=(String)session.getAttribute("admin");

if(admin==null){
    response.sendRedirect("login.jsp");
    return;
}

int id=Integer.parseInt(request.getParameter("id"));

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

String name="";
String father="";
String email="";
String mobile="";
String gender="";
String dob="";
String course="";
String enrollment="";
String semester="";
String address="";

try{

con=DBConnection.getConnection();

ps=con.prepareStatement("SELECT * FROM students WHERE id=?");

ps.setInt(1,id);

rs=ps.executeQuery();

if(rs.next()){

name=rs.getString("name");
father=rs.getString("father_name");
email=rs.getString("email");
mobile=rs.getString("mobile");
gender=rs.getString("gender");
dob=rs.getString("dob");
course=rs.getString("course");
enrollment=rs.getString("enrollment");
semester=rs.getString("semester");
address=rs.getString("address");

}

}catch(Exception e){

out.println(e);

}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Edit Student</title>

<style>

body{

font-family:Arial;
background:#f2f2f2;

}

.container{

width:600px;
margin:40px auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px gray;

}

input,select,textarea{

width:100%;
padding:10px;
margin-bottom:15px;

}

button{

width:100%;
padding:12px;
background:#800000;
color:white;
border:none;
font-size:18px;
cursor:pointer;

}

button:hover{

background:red;

}

</style>

</head>

<body>

<div class="container">

<h2 align="center">

Edit Student

</h2>

<form action="UpdateStudentServlet" method="post">

<input type="hidden" name="id" value="<%=id%>">

Name

<input type="text" name="name" value="<%=name%>">

Father Name

<input type="text" name="father" value="<%=father%>">

Email

<input type="email" name="email" value="<%=email%>">

Mobile

<input type="text" name="mobile" value="<%=mobile%>">

Gender

<select name="gender">

<option><%=gender%></option>

<option>Male</option>

<option>Female</option>

</select>

DOB

<input type="date" name="dob" value="<%=dob%>">

Course

<input type="text" name="course" value="<%=course%>">

Enrollment

<input type="text" name="enrollment" value="<%=enrollment%>">

Semester

<input type="text" name="semester" value="<%=semester%>">

Address

<textarea name="address"><%=address%></textarea>

<button>

Update Student

</button>

</form>

</div>

</body>

</html>