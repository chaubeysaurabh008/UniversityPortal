<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>

<html>

<head>

<title>Add Student</title>

</head>

<body>

<h2>Add Student</h2>

<form action="AddStudentServlet" method="post">

Name<br>
<input type="text" name="name"><br><br>

Email<br>
<input type="email" name="email"><br><br>

Password<br>
<input type="password" name="password"><br><br>

Course<br>
<input type="text" name="course"><br><br>

Enrollment<br>
<input type="text" name="enrollment"><br><br>

<button type="submit">

Save Student

</button>

</form>

</body>

</html>