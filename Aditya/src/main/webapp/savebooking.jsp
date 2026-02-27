<%@ page import="java.util.*, model.Booking" %>

<%
ArrayList<Booking> list =
    (ArrayList<Booking>) application.getAttribute("list");

if(list == null){
    list = new ArrayList<>();
}

String name = request.getParameter("name");
String event = request.getParameter("event");
String date = request.getParameter("date");
String location = request.getParameter("location");
String priceStr = request.getParameter("price");

if(name != null && event != null && date != null 
   && location != null && priceStr != null){

    int price = Integer.parseInt(priceStr);

    Booking b = new Booking(name,event,date,location,price,"Pending");
    list.add(b);

    application.setAttribute("list",list);
}

response.sendRedirect("Userdashboard.jsp");
%>