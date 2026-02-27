<!DOCTYPE html>
<html>
<head>
<title>User Dashboard</title>
<link rel="icon" type="image/png" href="https://img.freepik.com/premium-vector/alphabetical-letter-e-logo-collection_647881-448.jpg?semt=ais_hybrid&w=740&q=80">


<style>
body{
    margin:0;
    font-family:'Segoe UI';
    background:linear-gradient(135deg,#667eea,#764ba2);
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.card{
    background:white;
    padding:40px;
    width:400px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 15px 30px rgba(0,0,0,0.2);
}

h2{
    margin-bottom:25px;
}

a{
    display:block;
    margin:15px 0;
    padding:12px;
    border-radius:8px;
    text-decoration:none;
    color:white;
    font-weight:bold;
    transition:0.3s;
}

.request{background:#28a745;}
.view{background:#17a2b8;}
.back{background:#dc3545;}

a:hover{
    opacity:0.85;
    transform:scale(1.05);
}
</style>

</head>
<body>

<div class="card">
    <h2>User Dashboard</h2>
    <a href="booking.jsp" class="request">Request Booking</a>
    <a href="viewbooking.jsp" class="view">View Bookings</a>
    <a href="Balloon.jsp" class="back">Back</a>
</div>

</body>
</html>