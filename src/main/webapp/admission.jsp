<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BBD University Admission Portal</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    background:#f2f2f2;
}

.container{
    width:650px;
    margin:30px auto;
    background:#fff;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,.2);
}

h1{
    text-align:center;
    color:#c00000;
    margin-bottom:25px;
}

label{
    font-weight:bold;
    display:block;
    margin-top:12px;
}

input,select,textarea{
    width:100%;
    padding:10px;
    margin-top:5px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:15px;
}

textarea{
    resize:none;
}

button{
    width:100%;
    margin-top:20px;
    padding:12px;
    background:#c00000;
    color:white;
    border:none;
    border-radius:5px;
    font-size:17px;
    cursor:pointer;
}

button:hover{
    background:#900000;
}

</style>

</head>
<body>

<div class="container">

<h1>BBD University Admission Form</h1>

<form action="AdmissionServlet" method="post">

<label>Full Name</label>
<input type="text" name="fullName" required>

<label>Father's Name</label>
<input type="text" name="fatherName" required>

<label>Email</label>
<input type="email" name="email" required>

<label>Mobile Number</label>
<input type="text" name="mobile" required>

<label>Gender</label>
<select name="gender">
    <option>Male</option>
    <option>Female</option>
    <option>Other</option>
</select>

<label>Date of Birth</label>
<input type="date" name="dob">

<label>Course</label>
<select name="course">
    <option>B.Tech CSE</option>
    <option>BCA</option>
    <option>BBA</option>
    <option>MCA</option>
    <option>MBA</option>
</select>

<label>Address</label>
<textarea name="address" rows="4"></textarea>

<button type="submit">Apply Now</button>

</form>

</div>

</body>
</html>