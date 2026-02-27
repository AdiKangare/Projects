<%
String message = "";

if(request.getMethod().equalsIgnoreCase("POST")){

    String username = request.getParameter("username");
    String password = request.getParameter("password");

    if("Yashdip".equals(username) && "yashu".equals(password)){
        
        session.setAttribute("admin", "true");
        response.sendRedirect("Admin.jsp");
        return;

    } else {
        message = "Invalid Username or Password!";
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Login</title>
<link rel="icon" type="image/png" href="https://img.freepik.com/premium-vector/alphabetical-letter-e-logo-collection_647881-448.jpg?semt=ais_hybrid&w=740&q=80">


<style>
body{
    margin:0;
    font-family:'Segoe UI';
    background:linear-gradient(135deg,#1d2671,#c33764);
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.login-box{
    background:white;
    padding:40px;
    width:350px;
    border-radius:15px;
    box-shadow:0 20px 40px rgba(0,0,0,0.3);
    text-align:center;
}

h2{
    margin-bottom:25px;
}

input{
    width:100%;
    padding:12px;
    margin:10px 0;
    border-radius:8px;
    border:1px solid #ccc;
}

button{
    width:100%;
    padding:12px;
    background:#007bff;
    color:white;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#0056b3;
}

.error{
    color:red;
    margin-bottom:10px;
}
</style>
</head>

<body>

<div class="login-box">
    <h2>Admin Login</h2>

    <% if(!message.isEmpty()){ %>
        <div class="error"><%= message %></div>
    <% } %>

    <form method="post">
        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>
</div>

</body>
</html>