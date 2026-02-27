<!DOCTYPE html>
<html>
<head>
<title>Request Booking</title>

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

h2{
    text-align:center;
    margin-bottom:20px;
}

input, select{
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
    cursor:pointer;
}

button:hover{
    background:#0056b3;
}
</style>
</head>

<body>

<div class="form-card">
<h2>Book Event</h2>

<form action="savebooking.jsp" method="post">

    <input type="text" name="name" placeholder="Name" required>

    <!-- Event Dropdown -->
    <select name="event" id="event" onchange="setPrice()" required>

        <optgroup label="Personal Events">
            <option value="Birthday Party">Birthday Party</option>
            <option value="Anniversary">Anniversary</option>
            <option value="Baby Shower">Baby Shower</option>
        </optgroup>

        <optgroup label="Wedding Events">
            <option value="Wedding">Wedding</option>
            <option value="Reception">Reception</option>
            <option value="Mehndi Ceremony">Mehndi Ceremony</option>
        </optgroup>

        <optgroup label="Celebrations">
            <option value="Diwali Decoration">Diwali Decoration</option>
            <option value="Navratri Event">Navratri Event</option>
            <option value="Ganesh Utsav">Ganesh Utsav</option>
        </optgroup>

    </select>

    <input type="date" name="date" required>
    <input type="text" name="location" placeholder="Location" required>

    <!-- Auto Price -->
    <input type="text" name="price" id="price" readonly required>

    <button type="submit">Submit Request</button>

</form>

</div>

<script>
function setPrice(){

    var event = document.getElementById("event").value;
    var priceField = document.getElementById("price");

    var prices = {
        "Birthday Party": 5000,
        "Anniversary": 5000,
        "Baby Shower": 3000,

        "Wedding": 20000,
        "Reception": 14000,
        "Mehndi Ceremony": 8000,

        "Diwali Decoration": 10000,
        "Navratri Event": 15000,
        "Ganesh Utsav": 18000
    };

    priceField.value = prices[event];
}

// Set default price on page load
window.onload = function() {
    setPrice();
};
</script>

</body>
</html>