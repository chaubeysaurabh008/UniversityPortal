<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Student Registration</title>

<style>

body{
margin:0;
background:#f2f2f2;
font-family:Arial;
}

.container{
width:450px;
margin:50px auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px gray;
}

h1{
text-align:center;
color:red;
}

input{
width:100%;
padding:10px;
margin:8px 0;
border:1px solid #ccc;
border-radius:5px;
}

button{
width:100%;
padding:12px;
background:red;
color:white;
border:none;
border-radius:5px;
font-size:17px;
cursor:pointer;
}

button:hover{
background:darkred;
}

</style>

</head>

<body>

<div class="container">

<h1>Student Registration</h1>

<form action="register" method="post">

<input type="text"
name="name"
placeholder="Enter Name"
required>

<input type="email"
name="email"
placeholder="Enter Email"
required>

<input type="password"
name="password"
placeholder="Enter Password"
required>

<input type="text"
name="course"
placeholder="Course"
required>

<input type="text"
name="enrollment"
placeholder="Enrollment Number"
required>

<button type="submit">

Register

</button>

</form>

</div>

</body>

</html>