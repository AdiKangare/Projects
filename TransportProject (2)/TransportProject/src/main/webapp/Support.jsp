<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
HttpSession sess = request.getSession(false);
if(sess == null || !"user".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}
%>

<html>
<head>
<title>Support</title>

<style>
.box{background:white;width:400px;margin:40px auto;padding:25px;border-radius:10px;box-shadow:0 10px 20px rgba(0,0,0,.1);}
textarea,input,button{width:100%;padding:10px;margin:8px;}
button{background:#203a43;color:white;border:none;}
</style>
</head>
<body>
<div class="box">
<h2> Support</h2>
<form>
Subject:<input type="text">
Message:<textarea rows="4"></textarea>
<button>Send</button>
</form>
</div>
</body>
</html>