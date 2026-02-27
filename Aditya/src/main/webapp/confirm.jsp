<%@ page import="java.util.*, model.Booking" %>

<%
ArrayList<Booking> list =
    (ArrayList<Booking>) application.getAttribute("list");

String indexStr = request.getParameter("index");

if(list != null && indexStr != null){

    int index = Integer.parseInt(indexStr);

    if(index >= 0 && index < list.size()){
        list.get(index).setStatus("Confirmed");
    }
}

response.sendRedirect("Admin.jsp");
%>