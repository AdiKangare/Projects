<%@ page import="java.util.*, model.Booking" %>

<%
/* SECURITY CHECK */
String admin = (String) session.getAttribute("admin");
if(admin == null){
    response.sendRedirect("AdminLogin.jsp");
    return;
}

ArrayList<Booking> list =
    (ArrayList<Booking>) application.getAttribute("list");

int total = 0;
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>
<link rel="icon" type="image/png" href="https://img.freepik.com/premium-vector/alphabetical-letter-e-logo-collection_647881-448.jpg?semt=ais_hybrid&w=740&q=80">


<style>
body{
    font-family:'Segoe UI';
    background:#eef2f3;
    padding:30px;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
}

th{
    background:#007bff;
    color:white;
    padding:10px;
}

td{
    padding:10px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

a{
    background:#28a745;
    padding:6px 10px;
    color:white;
    text-decoration:none;
    border-radius:5px;
}

a:hover{
    opacity:0.85;
}

.logout{
    background:#dc3545;
}
</style>
</head>

<body>

<h2>Pending Requests</h2>

<table>
<tr>
<th>Name</th>
<th>Event</th>
<th>Date</th>
<th>Location</th>
<th>Price</th>
<th>Action</th>
</tr>

<%
if(list != null){
    for(int i=0;i<list.size();i++){
        Booking b = list.get(i);
        if(b.getStatus().equals("Pending")){
            total += b.getPrice();
%>
<tr>
<td><%= b.getName() %></td>
<td><%= b.getEventType() %></td>
<td><%= b.getDate() %></td>
<td><%= b.getLocation() %></td>
<td><%= b.getPrice() %></td>
<td>
<a href="confirm.jsp?index=<%= i %>">Confirm</a>
</td>
</tr>
<%
        }
    }
}
%>

</table>

<br>
<b>Total Pending Revenue: Rs <%= total %></b>

<br><br>
<a href="Logout.jsp" class="logout">Logout</a>
  <a href="adminview.jsp" class="view">View Bookings</a>

</body>
</html>