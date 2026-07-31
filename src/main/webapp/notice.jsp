<%@ page import="java.sql.*"%>
<%@ page import="com.project.DBConnection"%>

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
<title>Notice Board</title>

<link rel="stylesheet" href="style.css">

<style>

.notice-box{

width:700px;
margin:40px auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px gray;

}

textarea{

width:100%;
height:180px;
padding:10px;
font-size:16px;
margin-top:10px;

}

button{

margin-top:20px;
padding:12px 25px;
background:maroon;
color:white;
border:none;
cursor:pointer;
border-radius:5px;

}

button:hover{

background:#a00000;

}

</style>

</head>

<body>

<header>

<h1>BBD University</h1>

</header>

<div class="notice-box">

<h2>Add New Notice</h2>

<form action="NoticeServlet" method="post">

<textarea
name="notice"
placeholder="Enter Notice Here..."
required>
</textarea>

<br>

<button type="submit">

Publish Notice

</button>

</form>

</div>

</body>

</html>