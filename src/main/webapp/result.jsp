<%@ page import="java.sql.*" %>
<%@ page import="com.project.DBConnection" %>

<%
String studentName = (String)session.getAttribute("studentName");
String enrollment = (String)session.getAttribute("enrollment");

if(studentName == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Student Result</title>

<style>

body{
    font-family:Arial;
    background:#f2f2f2;
}

.container{
    width:800px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px gray;
}

h2{
    text-align:center;
    color:#800000;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

table th,table td{
    border:1px solid #ccc;
    padding:12px;
    text-align:center;
}

th{
    background:#800000;
    color:white;
}

.pass{
    color:green;
    font-weight:bold;
}

.fail{
    color:red;
    font-weight:bold;
}

.btn{
    display:inline-block;
    margin-top:20px;
    padding:10px 20px;
    background:#800000;
    color:white;
    text-decoration:none;
    border-radius:5px;
}

</style>

</head>

<body>

<div class="container">

<h2>Student Result</h2>

<p><b>Name:</b> <%=studentName%></p>
<p><b>Enrollment:</b> <%=enrollment%></p>

<table>

<tr>
<th>Semester</th>
<th>Sub1</th>
<th>Sub2</th>
<th>Sub3</th>
<th>Sub4</th>
<th>Sub5</th>
<th>Total</th>
<th>%</th>
<th>Status</th>
</tr>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

    con = DBConnection.getConnection();

    ps = con.prepareStatement(
        "SELECT * FROM results WHERE enrollment=? ORDER BY semester"
    );

    ps.setString(1,enrollment);

    rs = ps.executeQuery();

    while(rs.next()){

        double percentage = rs.getDouble("percentage");
        String status = percentage >= 40 ? "PASS" : "FAIL";
%>

<tr>

<td><%=rs.getString("semester")%></td>
<td><%=rs.getInt("subject1")%></td>
<td><%=rs.getInt("subject2")%></td>
<td><%=rs.getInt("subject3")%></td>
<td><%=rs.getInt("subject4")%></td>
<td><%=rs.getInt("subject5")%></td>
<td><%=rs.getInt("total")%></td>
<td><%=percentage%></td>

<td class="<%=status.equals("PASS") ? "pass":"fail"%>">

<%=status%>

</td>

</tr>

<%
    }

}catch(Exception e){

    out.println(e);

}finally{

    try{
        if(rs!=null) rs.close();
        if(ps!=null) ps.close();
        if(con!=null) con.close();
    }catch(Exception ex){}
}
%>

</table>

<a href="studentDashboard.jsp" class="btn">Back to Dashboard</a>

</div>

</body>
</html>