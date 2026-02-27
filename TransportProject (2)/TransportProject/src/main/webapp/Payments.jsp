<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnector" %>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
HttpSession sess = request.getSession(false);
if(sess == null || !"user".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}

String username = sess.getAttribute("username").toString();

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

String status = "";
int tripId = 0;
int routeId = 0;
int amount = 0;

try {
    con = DBConnector.getConnection();

    ps = con.prepareStatement(
        "SELECT trip_id, route_id, status FROM trip " +
        "WHERE trip_name=? ORDER BY trip_id DESC LIMIT 1"
    );
    ps.setString(1, username);
    rs = ps.executeQuery();

    if(rs.next()){
        tripId = rs.getInt("trip_id");
        routeId = rs.getInt("route_id");
        status = rs.getString("status");
    }

    boolean isConfirmed = "Confirmed".equalsIgnoreCase(status);

    if(isConfirmed){
        PreparedStatement ps2 = con.prepareStatement(
            "SELECT distance FROM route WHERE route_id=?"
        );
        ps2.setInt(1, routeId);
        ResultSet rs2 = ps2.executeQuery();

        if(rs2.next()){
            int distance = rs2.getInt("distance");
            amount = distance * 20;
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payments</title>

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
    padding:40px;
}

.card{
    background:white;
    width:400px;
    padding:30px;
    border-radius:15px;
    box-shadow:0 15px 30px rgba(0,0,0,.15);
}

.status-pending{color:orange;font-weight:bold;}
.status-confirmed{color:green;font-weight:bold;}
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

<h2>💳 Payment Details</h2><br>

<%
if(!isConfirmed){
%>

<div class="card">
    <p>Your trip status is:</p>
    <p class="status-pending"><%= status %></p>
    <br>
    <p>Payment will be available after admin confirms your trip.</p>
</div>

<%
}else{
%>

<div class="card">
    <p><b>Trip ID:</b> <%= tripId %></p>
    <p><b>Amount:</b> ₹ <%= amount %></p>
    <p class="status-confirmed">Ready for Payment</p>
</div>

<%
}
%>

</div>
</div>

</body>
</html>

<%
} catch(Exception e){
    out.println(e);
} finally {
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>