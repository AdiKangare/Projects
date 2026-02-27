<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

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
    width:400px;
    background:white;
    padding:35px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
    text-align:center;
}

.container h2{
    margin-bottom:25px;
    color:#333;
}

input{
    width:100%;
    padding:12px;
    margin:10px 0;
    border-radius:8px;
    border:1px solid #ccc;
    outline:none;
    transition:0.3s;
}

input:focus{
    border-color:#667eea;
    box-shadow:0 0 5px rgba(102,126,234,0.5);
}

button{
    width:100%;
    padding:12px;
    margin-top:15px;
    border:none;
    border-radius:8px;
    background:#28a745;
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    background:#218838;
    transform:scale(1.05);
}

p{
    margin-top:15px;
    font-size:14px;
}

a{
    color:#667eea;
    text-decoration:none;
    font-weight:500;
}

a:hover{
    text-decoration:underline;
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
    <h2>Create Account 📝</h2>
    
    <form action="UserLogin.jsp" method="post">
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email Address" required>
        <input type="password" name="password" placeholder="Password" required>
        <input type="text" name="mobile" placeholder="Mobile Number" required>
        <button type="submit">Register</button>
    </form>
    
    <p>Already registered? <a href="UserLogin.jsp">Login here</a></p>
    
    <div class="footer">
        © 2026 Event Management System
    </div>
</div>

</body>
</html>