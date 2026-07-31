<%@ page import="java.sql.*" %>
<%@ page import="com.project.DBConnection" %>

<%
String admin = (String)session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("login.jsp");
    return;
}

int totalStudents = 0;
int totalAdmissions = 0;
int approvedAdmissions = 0;
int totalResults = 0;

Connection con = null;
Statement st = null;
ResultSet rs = null;

try{

    con = DBConnection.getConnection();
    st = con.createStatement();

    rs = st.executeQuery("SELECT COUNT(*) FROM students");
    if(rs.next()) totalStudents = rs.getInt(1);
    rs.close();

    rs = st.executeQuery("SELECT COUNT(*) FROM admissions");
    if(rs.next()) totalAdmissions = rs.getInt(1);
    rs.close();

    rs = st.executeQuery("SELECT COUNT(*) FROM admissions WHERE status='Approved'");
    if(rs.next()) approvedAdmissions = rs.getInt(1);
    rs.close();

    rs = st.executeQuery("SELECT COUNT(*) FROM results");
    if(rs.next()) totalResults = rs.getInt(1);

}catch(Exception e){
    out.println(e);
}finally{
    try{
        if(rs!=null) rs.close();
        if(st!=null) st.close();
        if(con!=null) con.close();
    }catch(Exception ex){}
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Dashboard Statistics</title>

<style>

body{
    margin:0;
    font-family:Arial;
    background:#f4f4f4;
}

.container{
    width:95%;
    margin:30px auto;
}

h1{
    text-align:center;
    color:#800000;
}

.cards{
    display:flex;
    justify-content:space-between;
    flex-wrap:wrap;
    margin-top:30px;
}

.card{
    width:22%;
    background:white;
    border-radius:10px;
    padding:25px;
    text-align:center;
    box-shadow:0 0 10px #ccc;
    margin-bottom:20px;
}

.card h2{
    color:#800000;
    font-size:35px;
}

.card p{
    font-size:18px;
}

.btn{
    display:inline-block;
    margin-top:30px;
    padding:12px 20px;
    background:#800000;
    color:white;
    text-decoration:none;
    border-radius:5px;
}

@media(max-width:900px){

.card{
    width:48%;
}

}

@media(max-width:600px){

.card{
    width:100%;
}

}

</style>

</head>

<body>

<div class="container">

<h1>University Dashboard Statistics</h1>

<div class="cards">

<div class="card">
<h2><%=totalStudents%></h2>
<p>Total Students</p>
</div>

<div class="card">
<h2><%=totalAdmissions%></h2>
<p>Total Admissions</p>
</div>

<div class="card">
<h2><%=approvedAdmissions%></h2>
<p>Approved Admissions</p>
</div>

<div class="card">
<h2><%=totalResults%></h2>
<p>Uploaded Results</p>
</div>

</div>

<center>
<a href="admin.jsp" class="btn">⬅ Back to Dashboard</a>
</center>

</div>

</body>
</html>