<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>

<title>Admission Portal</title>

<style>

body{

font-family:Arial;

background-color:#f5f5f5;

}

.container{

width:450px;

margin:auto;

margin-top:40px;

padding:20px;

background:white;

border-radius:10px;

box-shadow:0px 0px 10px gray;

}

h1{

text-align:center;

color:red;

}

input{

width:100%;

padding:5px;

margin-top:10px;

}

button{

width:100%;

padding:10px;

margin-top:10px;

background:red;

color:white;

border:none;

}

</style>

</head>

<body>

<div class="container">

<h1>Admission Portal</h1>

<form action="register" method="post">

<label>Name</label>

<input
type="text"
name="name"
placeholder="Enter Name"
required>

<br><br>

<label>Email</label>

<input
type="email"
name="email"
placeholder="Enter Email"
required>

<br><br>

<label>Mobile Number</label>

<input
type="text"
name="mobile"
placeholder="Enter Mobile Number"
required>

<br><br>

<button type="submit">

Apply Now

</button>

</form>

</div>

</body>

</html>