<!DOCTYPE html>
<html>
<head>
<title>Request Booking</title>
<link rel="icon" type="image/png" href="https://img.freepik.com/premium-vector/alphabetical-letter-e-logo-collection_647881-448.jpg?semt=ais_hybrid&w=740&q=80">

<style>
body{
    font-family:'Segoe UI';
    background:#f4f6f9;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}
.form-card{
    background:white;
    padding:40px;
    border-radius:15px;
    width:400px;
    box-shadow:0 15px 30px rgba(0,0,0,0.1);
}
input{
    width:100%;
    padding:10px;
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
}
button:hover{background:#0056b3;}
</style>
</head>
<body>

<div class="form-card">
<h2>Book Event</h2>
<form action="savebooking.jsp">
<input type="text" name="name" placeholder="Name" required>
<input type="text" name="event" placeholder="Event Type" required>
<input type="date" name="date" required>
<input type="text" name="location" placeholder="Location" required>
<input type="number" name="price" placeholder="Price" required>
<button type="submit">Submit Request</button>
</form>
</div>

</body>
</html>