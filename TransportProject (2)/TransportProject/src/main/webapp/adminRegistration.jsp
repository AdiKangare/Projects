<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport System | Admin Registration</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}
body{
    min-height:100vh;
    background:linear-gradient(120deg,#0f2027,#203a43,#2c5364);
    display:flex;
    justify-content:center;
    align-items:center;
}
.container{
    background:#fff;
    width:420px;
    padding:35px;
    border-radius:15px;
    box-shadow:0 15px 30px rgba(0,0,0,.3);
    animation:slideIn .8s ease;
}
@keyframes slideIn{
    from{opacity:0;transform:translateY(40px);}
    to{opacity:1;transform:translateY(0);}
}
h2{text-align:center;margin-bottom:20px;color:#203a43;}
.input-group{margin-bottom:15px;}
.input-group label{font-size:14px;color:#333;}
.input-group input{
    width:100%;
    padding:10px;
    margin-top:6px;
    border-radius:6px;
    border:1px solid #ccc;
    outline:none;
    transition:.3s;
}
.input-group input:focus{
    border-color:#203a43;
    box-shadow:0 0 6px rgba(32,58,67,.4);
}
.password-box{position:relative;}
.password-box input{padding-right:35px;}
.toggle{
    position:absolute;
    right:10px;
    top:50%;
    transform:translateY(-50%);
    cursor:pointer;
    font-size:18px;
}
button{
    width:100%;
    padding:12px;
    background:#203a43;
    color:white;
    border:none;
    border-radius:6px;
    font-size:16px;
    cursor:pointer;
    margin-top:10px;
    transition:.3s;
}
button:hover{background:#2c5364;}
.footer{text-align:center;margin-top:15px;}
.footer a{
    text-decoration:none;
    color:#203a43;
    font-weight:bold;
}
.footer a:hover{text-decoration:underline;}
@media(max-width:500px){
    .container{width:90%;}
}
</style>

<script>
function validateForm(){
    let pass=document.getElementById("password").value;
    let cpass=document.getElementById("cpassword").value;

    if(pass!==cpass){
        alert("❌ Passwords do not match");
        return false;
    }
    return true;
}

function togglePassword(id,el){
    let input=document.getElementById(id);
    if(input.type==="password"){
        input.type="text";
        el.textContent="🙈";
    }else{
        input.type="password";
        el.textContent="👁";
    }
}
</script>

</head>
<body>

<div class="container">
<h2>🔐 Admin Registration</h2>

<form action="AdminRegisterServlet" method="post" onsubmit="return validateForm()">

<div class="input-group">
<label>Full Name</label>
<input type="text" name="name" required>
</div>

<div class="input-group">
<label>Email (Username)</label>
<input type="email" name="email" required>
</div>

<div class="input-group">
<label>Password</label>
<div class="password-box">
<input type="password" id="password" name="password" required>
<span class="toggle" onclick="togglePassword('password',this)">👁</span>
</div>
</div>

<div class="input-group">
<label>Confirm Password</label>
<div class="password-box">
<input type="password" id="cpassword" name="cpassword" required>
<span class="toggle" onclick="togglePassword('cpassword',this)">👁</span>
</div>
</div>

<button type="submit">Register Admin</button>

<div class="footer">
<p>Already Registered? <a href="Login.jsp">Login Here</a></p>
</div>

</form>
</div>

</body>
</html>