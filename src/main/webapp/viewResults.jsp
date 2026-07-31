<%@ page import="java.sql.*" %>
<%@ page import="com.project.DBConnection" %>

<%
String admin = (String)session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>View Results</title>

<style>

body{
    font-family:Arial;
    background:#f4f4f4;
}

.container{
    width:95%;
    margin:30px auto;
    background:white;
    padding:20px;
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

th,td{
    border:1px solid #ddd;
    padding:10px;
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

<h2>All Student Results</h2>

<table>

<tr>
<th>ID</th>
<th>Enrollment</th>
<th>Semester</th>
<th>Subject 1</th>
<th>Subject 2</th>
<th>Subject 3</th>
<th>Subject 4</th>
<th>Subject 5</th>
<th>Total</th>
<th>Percentage</th>
<th>Status</th>
</tr>

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

    con=DBConnection.getConnection();

    ps=con.prepareStatement("SELECT * FROM results ORDER BY enrollment, semester");

    rs=ps.executeQuery();

    while(rs.next()){

        double percentage=rs.getDouble("percentage");
        String status=percentage>=40 ? "PASS" : "FAIL";

%>

<tr>

<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("enrollment")%></td>
<td><%=rs.getString("semester")%></td>
<td><%=rs.getInt("subject1")%></td>
<td><%=rs.getInt("subject2")%></td>
<td><%=rs.getInt("subject3")%></td>
<td><%=rs.getInt("subject4")%></td>
<td><%=rs.getInt("subject5")%></td>
<td><%=rs.getInt("total")%></td>
<td><%=String.format("%.2f", percentage)%>%</td>

<td class="<%=status.equals("PASS")?"pass":"fail"%>">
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

<a href="admin.jsp" class="btn">⬅ Back to Dashboard</a>

</div>

</body>
</html>