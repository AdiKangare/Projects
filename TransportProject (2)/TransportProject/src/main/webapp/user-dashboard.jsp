<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
    HttpSession sess = request.getSession(false);
if(sess == null || !"user".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}
    String username = (String) sess.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport System | User Dashboard</title>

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
    align-items:center;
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

.content{flex:1;padding:25px;}

.cards{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
    gap:20px;
}

.card{
    background:white;
    padding:22px;
    border-radius:12px;
    box-shadow:0 10px 20px rgba(0,0,0,.1);
    transition:.3s;
    cursor:pointer;
}
.card:hover{transform:translateY(-6px);}

.card h3{color:#203a43;margin-bottom:10px;}
.card p{color:#555;}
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
        <h2>User Dashboard</h2><br>

        <div class="cards">

            <div class="card" onclick="location.href='BookTrip.jsp'">
                <h3>📦 Book Transport</h3>
                <p>Select route and vehicle to book your trip.</p>
            </div>

            <div class="card" onclick="location.href='MyBookings.jsp'">
                <h3>📄 My Bookings</h3>
                <p>Check your booking history and status.</p>
            </div>

            <div class="card" onclick="location.href='Payments.jsp'">
                <h3>💳 Payments</h3>
                <p>View your invoices and payments.</p>
            </div>

            <div class="card" onclick="location.href='Profile.jsp'">
                <h3>👤 Profile</h3>
                <p>Update your personal information.</p>
            </div>

        </div>
    </div>

</div>

</body>
</html>