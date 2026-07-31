<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Login Portal</title>

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial;
    background:#f2f2f2;
}

.container{
    width:400px;
    margin:80px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px gray;
}

h1{
    text-align:center;
    color:#800000;
}

label{
    font-weight:bold;
}

select,input{

    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
    border:1px solid gray;
    border-radius:5px;

}

button{

    width:100%;
    padding:12px;
    background:#800000;
    color:white;
    border:none;
    border-radius:5px;
    font-size:18px;
    cursor:pointer;

}

button:hover{

    background:#a00000;

}

</style>

</head>

<body>

<div class="container">

<h1>University Login</h1>

<form action="LoginServlet" method="post">

<label>Select Role</label>

<select name="role">

<option value="admin">Admin</option>

<option value="student">Student</option>

</select>

<label>Username / Email</label>

<input
type="text"
name="username"
placeholder="Enter Username or Email"
required>

<label>Password</label>

<input
type="password"
name="password"
placeholder="Enter Password"
required>

<button type="submit">

LOGIN

</button>

</form>

</div>

</body>
</html>