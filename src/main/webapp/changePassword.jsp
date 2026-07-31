<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
String studentName=(String)session.getAttribute("studentName");

if(studentName==null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Change Password</title>

<link rel="stylesheet" href="style.css">

<style>

.form-box{

width:450px;
margin:50px auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px #ccc;

}

.form-box h2{

text-align:center;
color:maroon;
margin-bottom:20px;

}

.form-box input{

width:100%;
padding:12px;
margin:10px 0;
border:1px solid #ccc;
border-radius:5px;

}

.form-box button{

width:100%;
padding:12px;
background:maroon;
color:white;
border:none;
border-radius:5px;
font-size:16px;
cursor:pointer;

}

.form-box button:hover{

background:#a00000;

}

.back{

display:block;
margin-top:20px;
text-align:center;
text-decoration:none;
font-weight:bold;
color:maroon;

}

</style>

</head>

<body>

<header>

<h1>BABU BANARASI DAS UNIVERSITY</h1>

</header>

<div class="form-box">

<h2>Change Password</h2>

<form action="ChangePasswordServlet" method="post">

<input
type="password"
name="oldPassword"
placeholder="Enter Old Password"
required>

<input
type="password"
name="newPassword"
placeholder="Enter New Password"
required>

<input
type="password"
name="confirmPassword"
placeholder="Confirm New Password"
required>

<button type="submit">

Update Password

</button>

</form>

<a href="studentDashboard.jsp" class="back">

Back to Dashboard

</a>

</div>

</body>
</html>