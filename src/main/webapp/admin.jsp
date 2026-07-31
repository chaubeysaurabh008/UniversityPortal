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

<title>Admin Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial;
}

body{
    background:#f4f4f4;
}

.header{

    background:#800000;
    color:white;
    padding:20px;

}

.header h1{

    display:inline;

}

.header p{

    float:right;
    margin-top:5px;
    font-size:18px;

}

.container{

    width:1100px;
    margin:30px auto;

}

.card{

    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 10px gray;

}

.card h2{

    margin-bottom:20px;
    color:#800000;

}

.btn{

    display:inline-block;
    width:220px;
    padding:15px;
    margin:10px;
    text-align:center;
    text-decoration:none;
    background:#800000;
    color:white;
    border-radius:6px;
    font-size:18px;

}

.btn:hover{

    background:#a00000;

}

.footer{

    margin-top:50px;
    text-align:center;
    padding:20px;
    background:#800000;
    color:white;

}

</style>

</head>

<body>

<div class="header">

<h1>BBD University Admin Dashboard</h1>

<p>Welcome, <%=admin%></p>

</div>

<div class="container">

<div class="card">

<h2>Administration Panel</h2>

<a href="viewAdmissions.jsp" class="btn">
View Admission Requests
</a>

<a href="addStudent.jsp" class="btn">
Add Student
</a>

<a href="viewStudents.jsp" class="btn">
View Students
</a>

<a href="searchStudent.jsp" class="btn">
Search Student
</a>

<a href="dashboardStats.jsp" class="btn">
Dashboard Statistics
</a>

<a href="uploadResult.jsp" class="btn">
Upload Result
</a>

<a href="result.jsp" class="btn">
View Results
</a>

<a href="attendance.jsp" class="btn">
Attendance Management
</a>

<a href="changePassword.jsp" class="btn">
Change Password
</a>

<a href="LogoutServlet" class="btn">
Logout
</a>

</div>

</div>

<div class="footer">

<h3>BBD University Portal</h3>

<p>© 2026 BBD University. All Rights Reserved.</p>

</div>

</body>

</html>