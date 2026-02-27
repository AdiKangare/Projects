<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnector" %>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
HttpSession sess = request.getSession(false);
if(sess== null || !"user".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}

    String username = sess.getAttribute("username").toString();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Bookings</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Segoe UI,sans-serif;
}
body{background:#f4f7fb;}

.navbar{
    background:linear-gradient(120deg,#0f2027,#203a43,#2c5364);
    color:white;
    padding:15px 25px;
    display:flex;
    justify-content:space-between;
}

.main{display:flex;min-height:calc(100vh - 60px);}

.sidebar{
    width:230px;
    background:#203a43;
    color:white;
    padding:20px;
}

.sidebar a{
    display:block;
    color:white;
    text-decoration:none;
    padding:12px;
    margin-bottom:10px;
    border-radius:6px;
    transition:.3s;
}
.sidebar a:hover{background:#2c5364;}

.content{
    flex:1;
    padding:30px;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
    border-radius:10px;
    overflow:hidden;
    box-shadow:0 10px 20px rgba(0,0,0,.1);
}

th{
    background:#203a43;
    color:white;
    padding:12px;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #eee;
}

tr:hover{background:#f1f1f1;}

.status-pending{color:orange;font-weight:bold;}
.status-confirmed{color:green;font-weight:bold;}
.status-rejected{color:red;font-weight:bold;}

.journey-notstarted{color:gray;font-weight:bold;}
.journey-started{color:blue;font-weight:bold;}
.journey-completed{color:green;font-weight:bold;}
</style>

</head>

<body>

<div class="navbar">
    <h2>🚚 Transport System</h2>
    <div>
        Welcome, <b><%= username %></b>
        &nbsp;
        <a style="color:white;text-decoration:none;" href="Logout.jsp">Logout</a>
    </div>
</div>

<div class="main">

    <div class="sidebar">
        <h3>Menu</h3>
        <a href="user-dashboard.jsp">🏠 Dashboard</a>
        <a href="BookTrip.jsp">📦 Book Trip</a>
        <a href="MyBookings.jsp">📄 My Bookings</a>
        <a href="Payments.jsp">💳 Payments</a>
        <a href="Profile.jsp">👤 Profile</a>
        <a href="Support.jsp">📞 Support</a>
    </div>

    <div class="content">
        <h2>📄 My Bookings</h2><br>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    con = DBConnector.getConnection();

    String sql = "SELECT r.source, r.destination, t.vehicle_no, t.trip_date, t.status, t.journey_status " +
                 "FROM trip t JOIN route r ON t.route_id = r.route_id " +
                 "WHERE t.trip_name=?";

    ps = con.prepareStatement(sql);
    ps.setString(1, username);
    rs = ps.executeQuery();
%>

<table>
<tr>
<th>Route</th>
<th>Vehicle</th>
<th>Trip Date</th>
<th>Status</th>
<th>Journey</th>
</tr>

<%
while(rs.next()){
    String status = rs.getString("status");
    String jStatus = rs.getString("journey_status");
%>

<tr>
<td><%= rs.getString("source") %> → <%= rs.getString("destination") %></td>
<td><%= rs.getString("vehicle_no") %></td>
<td><%= rs.getDate("trip_date") %></td>

<!-- Status -->
<td>
<%
if("Pending".equals(status)){
%>
<span class="status-pending">Pending</span>
<%
}else if("Confirmed".equals(status)){
%>
<span class="status-confirmed">Confirmed</span>
<%
}else{
%>
<span class="status-rejected">Rejected</span>
<%
}
%>
</td>

<!-- Journey Status -->
<td>
<%
if("Not Started".equals(jStatus)){
%>
<span class="journey-notstarted">Not Started</span>
<%
}else if("Started".equals(jStatus)){
%>
<span class="journey-started">Started</span>
<%
}else{
%>
<span class="journey-completed">Completed</span>
<%
}
%>
</td>

</tr>

<%
}
%>

</table>

<%
} catch(Exception e){
    out.println(e);
} finally {
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>

    </div>
</div>

</body>
</html>