<%@ page import="java.util.*, model.Booking" %>

<%
ArrayList<Booking> list =
    (ArrayList<Booking>) application.getAttribute("list");

int total = 0;

/* DELETE LOGIC */
String deleteIndex = request.getParameter("delete");

if(deleteIndex != null && list != null){
    int index = Integer.parseInt(deleteIndex);
    if(index >= 0 && index < list.size()){
        list.remove(index);
        application.setAttribute("list", list);
        response.sendRedirect("adminview.jsp");
        return;
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Confirmed Bookings</title>
<link rel="icon" type="image/png" href="https://img.freepik.com/premium-vector/alphabetical-letter-e-logo-collection_647881-448.jpg?semt=ais_hybrid&w=740&q=80">

<style>
body{
    font-family:'Segoe UI';
    background:#f4f6f9;
    padding:30px;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
}

th{
    background:#28a745;
    color:white;
    padding:10px;
}

td{
    padding:10px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

.delete-btn{
    background:red;
    color:white;
    border:none;
    padding:6px 10px;
    cursor:pointer;
}

.delete-btn:hover{
    background:darkred;
}

}

</style>
</head>


<body>

<h2>Confirmed Bookings</h2>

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
    for(int i = 0; i < list.size(); i++){
        Booking b = list.get(i);

        if(b.getStatus().equals("Confirmed")){
            total += b.getPrice();
%>
<tr>
<td><%= b.getName() %></td>
<td><%= b.getEventType() %></td>
<td><%= b.getDate() %></td>
<td><%= b.getLocation() %></td>
<td><%= b.getPrice() %></td>

<td>
    <form method="get" action="adminview.jsp">
        <input type="hidden" name="delete" value="<%= i %>">
        <button type="submit" class="delete-btn"
        onclick="return confirm('Are you sure you want to delete this booking?');">
        Delete
        </button>
    </form>
</td>
</tr>
<%
        }
    }
}
%>

</table>

<br>
<b>Total Confirmed Revenue: Rs <%= total %></b>

<br><br>
<button><a href="Admin.jsp" >Back</a></button> 

</body>
</html>