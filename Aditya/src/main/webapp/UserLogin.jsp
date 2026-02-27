<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
String error = "";

if(request.getMethod().equalsIgnoreCase("POST")){

    String email = request.getParameter("email");
    String password = request.getParameter("password");

    // Demo user (you can change this)
    String validEmail = "kangareaditya10@gmail.com";
    String validPassword = "adi123";

    if(email != null && password != null){
        if(email.equals(validEmail) && password.equals(validPassword)){
            session.setAttribute("user", email);
            response.sendRedirect("Userdashboard.jsp");
            return;
        }else{
            error = "Invalid Email or Password!";
        }
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Login</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI', sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(135deg, #667eea, #764ba2);
}

.container{
    width:380px;
    background:white;
    padding:35px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
    text-align:center;
}

.container h2{
    margin-bottom:20px;
    color:#333;
}

input{
    width:100%;
    padding:12px;
    margin:10px 0;
    border-radius:8px;
    border:1px solid #ccc;
    outline:none;
}

button{
    width:100%;
    padding:12px;
    margin-top:15px;
    border:none;
    border-radius:8px;
    background:#667eea;
    color:white;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#5a67d8;
}

.error{
    color:red;
    margin-bottom:10px;
    font-size:14px;
}

p{
    margin-top:15px;
    font-size:14px;
}

a{
    color:#667eea;
    text-decoration:none;
}

.footer{
    margin-top:15px;
    font-size:12px;
    color:#777;
}
</style>

</head>
<body>

<div class="container">
    <h2>Welcome Back 👋</h2>

    <% if(!error.equals("")){ %>
        <div class="error"><%= error %></div>
    <% } %>
    
    <form method="post">
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <button type="submit">Login</button>
    </form>
   
    <p>New user? <a href="userreg.jsp">Register here</a></p>
    
    <div class="footer">
        © 2026 Event Management System
    </div>
</div>

</body>
</html>