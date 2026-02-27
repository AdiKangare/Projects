<%@page import="util.DBConnector"%>
<%@page import="java.sql.*"%>
<%@page import="javax.servlet.http.HttpSession"%>

<%
HttpSession sess = request.getSession(false);
if(sess == null || !"user".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}

String username = (String) sess.getAttribute("username");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

int userId = 0;
String name = "";
String email = "";
String password = "";
String address = "";
String contact = "";

try{
    
    con = DBConnector.getConnection();

    ps = con.prepareStatement("SELECT * FROM users WHERE name=?");
    ps.setString(1, username);
    rs = ps.executeQuery();

    if(rs.next()){
        userId = rs.getInt("user_id");
        name = rs.getString("name");
        email = rs.getString("email");
        password = rs.getString("password");
        address = rs.getString("address");
        contact = rs.getString("contact");
    }

}catch(Exception e){
    out.println(e);
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile</title>

<link rel="stylesheet" 
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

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

.sidebar i{margin-right:8px;}

.content{
    flex:1;
    display:flex;
    justify-content:center;
    align-items:center;
    padding:20px;
}

.profile-container{
    width:100%;
    max-width:450px;
    position:relative;
}

.profile-card{
    background:white;
    padding:30px;
    border-radius:20px;
    box-shadow:0 20px 40px rgba(0,0,0,.15);
    text-align:center;
    animation:fadeIn .6s ease;
    transition:.4s;
}

.profile-card:hover{
    transform:translateY(-8px);
    box-shadow:0 30px 60px rgba(0,0,0,.25);
}

.profile-icon{
    font-size:80px;
    color:#203a43;
    margin-bottom:10px;
}

.profile-info{
    margin:15px 0;
    text-align:left;
}

.profile-card button{
    width:100%;
    padding:10px;
    margin-top:15px;
    background:#203a43;
    color:white;
    border:none;
    border-radius:8px;
    cursor:pointer;
    transition:.3s;
}

.profile-card button:hover{
    background:#2c5364;
}

.profile-edit{
    background:white;
    padding:30px;
    border-radius:20px;
    box-shadow:0 20px 40px rgba(0,0,0,.15);
    display:none;
    animation:slideUp .5s ease;
}

.profile-edit h2{
    text-align:center;
    margin-bottom:15px;
}

.profile-edit input{
    width:100%;
    padding:10px;
    margin:8px 0;
    border-radius:8px;
    border:1px solid #ddd;
}

.profile-edit button{
    width:100%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:8px;
    cursor:pointer;
    background:#203a43;
    color:white;
    transition:.3s;
}

.profile-edit button:hover{
    background:#2c5364;
}

.cancel-btn{
    background:#888 !important;
}

.cancel-btn:hover{
    background:#555 !important;
}

@keyframes fadeIn{
    from{opacity:0;transform:scale(.9);}
    to{opacity:1;transform:scale(1);}
}

@keyframes slideUp{
    from{opacity:0;transform:translateY(30px);}
    to{opacity:1;transform:translateY(0);}
}

@media(max-width:768px){
    .sidebar{
        display:none;
    }
    .main{
        flex-direction:column;
    }
}
</style>
</head>

<body>

<div class="navbar">
    <h2><i class="fa-solid fa-truck-fast"></i> Transport System</h2>
    <div>
        Welcome, <b><%= username %></b>
        &nbsp;
        <a style="color:white;text-decoration:none;" href="Logout.jsp">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
    </div>
</div>

<div class="main">

    <div class="sidebar">
        <h3>Menu</h3>
        <a href="user-dashboard.jsp"><i class="fa-solid fa-house"></i> Dashboard</a>
        <a href="BookTrip.jsp"><i class="fa-solid fa-box"></i> Book Trip</a>
        <a href="MyBookings.jsp"><i class="fa-solid fa-file-lines"></i> My Bookings</a>
        <a href="Payments.jsp"><i class="fa-solid fa-credit-card"></i> Payments</a>
        <a href="Profile.jsp"><i class="fa-solid fa-user"></i> Profile</a>
        <a href="Support.jsp"><i class="fa-solid fa-headset"></i> Support</a>
    </div>

    <div class="content">

        <div class="profile-container">

            <!-- VIEW CARD -->
            <div class="profile-card" id="viewCard">
                <i class="fa-solid fa-user-circle profile-icon"></i>
                <h2><%= name %></h2>
                <p><%= email %></p>

                <div class="profile-info">
                    <p><strong>Address:</strong> <%= address %></p>
                    <p><strong>Contact:</strong> <%= contact %></p>
                </div>

                <button onclick="showEdit()">
                    <i class="fa-solid fa-pen"></i> Update Profile
                </button>
            </div>

            <!-- EDIT FORM -->
            <div class="profile-edit" id="editForm">
                <h2><i class="fa-solid fa-user-pen"></i> Edit Profile</h2>

                <form action="UpdateProfile.jsp" method="post">
                    <input type="hidden" name="user_id" value="<%=userId%>">

                    <input type="text" name="name" value="<%=name%>" required>
                    <input type="email" name="email" value="<%=email%>" required>
                    <input type="text" name="password" value="<%=password%>" required>
                    <input type="text" name="address" value="<%=address%>" required>
                    <input type="text" name="contact" value="<%=contact%>" required>

                    <button type="submit">
                        <i class="fa-solid fa-check"></i> Save Changes
                    </button>

                    <button type="button" onclick="hideEdit()" class="cancel-btn">
                        Cancel
                    </button>
                </form>
            </div>

        </div>

    </div>
</div>

<script>
function showEdit(){
    document.getElementById("viewCard").style.display="none";
    document.getElementById("editForm").style.display="block";
}

function hideEdit(){
    document.getElementById("editForm").style.display="none";
    document.getElementById("viewCard").style.display="block";
}
</script>

</body>
</html>