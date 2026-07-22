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

<h1>Student Result Portal</h1>

<form action="resultview.jsp" method="post">

<label>Roll Number</label>

<input
type="text"
name="roll"
placeholder="Enter Roll Number"
required>

<br><br>

<label>Father's Name</label>

<input
type="text"
name="father"
placeholder="Enter Father's Name"
required>

<br><br>

<button type="submit">

VIEW RESULT

</button>

</form>

</div>

</body>

</html>