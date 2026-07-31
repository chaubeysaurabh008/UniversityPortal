<%@ page language="java" contentType="text/html;charset=UTF-8"%>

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
<title>Upload Result</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial;
}

body{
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

h2{

text-align:center;
color:#800000;
margin-bottom:20px;

}

label{

font-weight:bold;

}

input{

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

<h2>Upload Student Result</h2>

<form action="ResultServlet" method="post">

<label>Enrollment Number</label>
<input type="text" name="enrollment" required>

<label>Semester</label>
<input type="text" name="semester" required>

<label>Subject 1 Marks</label>
<input type="number" name="subject1" required>

<label>Subject 2 Marks</label>
<input type="number" name="subject2" required>

<label>Subject 3 Marks</label>
<input type="number" name="subject3" required>

<label>Subject 4 Marks</label>
<input type="number" name="subject4" required>

<label>Subject 5 Marks</label>
<input type="number" name="subject5" required>

<button type="submit">
Upload Result
</button>

</form>

<a href="admin.jsp" class="back">⬅ Back to Dashboard</a>

</div>

</body>
</html>