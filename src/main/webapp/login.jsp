<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>

<title>Student Result Portal</title>

<style>

body{

    margin:0;
    background:#f2f2f2;
    font-family:Arial;

}

.container{

    width:400px;

    margin:100px auto;

    background:white;

    padding:30px;

    border-radius:10px;

    box-shadow:0px 0px 10px gray;

}

h1{

    text-align:center;

    color:red;

}

label{

    font-size:18px;

}

input{

    width:100%;

    padding:10px;

    margin-top:5px;

    border:1px solid gray;

    border-radius:5px;

}

button{

    width:100%;

    padding:10px;

    background:red;

    color:white;

    border:none;

    border-radius:5px;

    cursor:pointer;

    font-size:18px;

}

button:hover{

    background:darkred;

}

</style>

</head>

<body>

<div class="container">

<h1>Admin login portal</h1>

<form action="login.jsp" method="post">

<label>Admin Id</label>

<input
type="text"
name="stu"
placeholder="Enter Admin Id"
required>

<br><br>

<label>Password</label>

<input
type="text"
name="Pass"
placeholder="Enter Password"
required>

<br><br>

<button type="submit">

LOGIN

</button>

</form>

</div>

</body>

</html>