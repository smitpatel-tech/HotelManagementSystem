<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Book a Room</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 0;
            color: #212529;
        }
        .navbar {
            background-color: #343a40;
            overflow: hidden;
            width: 100%;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .navbar .logo {
            float: left;
            color: white;
            padding: 14px 20px;
            text-decoration: none;
            font-size: 20px;
            font-weight: bold;
        }
        .navbar .nav-links {
            float: right;
        }
        .navbar a {
            display: inline-block;
            color: white;
            text-align: center;
            padding: 24px 16px;
            text-decoration: none;
            font-size: 17px;
            transition: background-color 0.3s, color 0.3s;
        }
        .navbar a:hover {
            background-color: #007bff;
            color: white;
        }
        .navbar .nav-user {
            padding: 24px 16px;
            color: #f8f9fa;
            display: inline-block;
        }
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 30px auto;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        h1, h2 {
            color: #343a40;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 10px;
        }
        form {
            max-width: 600px;
            margin: 20px auto;
            padding: 20px;
            background-color: #fdfdfd;
            border: 1px solid #eee;
            border-radius: 8px;
        }
        form div {
            margin-bottom: 15px;
        }
        form label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
        }
        form input[type="text"],
        form input[type="email"],
        form input[type="password"],
        form input[type="date"],
        form input[type="number"] {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        form input[type="submit"] {
            width: 100%;
            background-color: #007bff;
            color: white;
            padding: 14px 20px;
            margin: 8px 0;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: background-color 0.3s;
        }
        form input[type="submit"]:hover {
            background-color: #0056b3;
        }
    </style>
    
</head>
<body>
    <jsp:useBean id="user" scope="session" class="model.User" />
    <%
        if (user.getEmail() == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>
    
    <div class="navbar">
        <a href="index.jsp" class="logo">HotelBooking</a>
        <div class="nav-links">
            <span class="nav-user">Welcome, ${sessionScope.user.name}</span>
            <a href="rooms.jsp">Rooms</a>
            <a href="myBookings.jsp">My Bookings</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <form action="bookRoom" method="post">
            <h2>Book Room: ${param.roomNumber}</h2>
            <input type="hidden" name="roomId" value="${param.roomId}">

            <div>
                <label for="checkIn">Check-in Date:</label>
                <input type="date" id="checkIn" name="checkIn" required>
            </div>
            
            <div>
                <label for="checkOut">Check-out Date:</label>
                <input type="date" id="checkOut" name="checkOut" required>
            </div>
            
            <input type="submit" value="Confirm Booking">
        </form>
    </div>

</body>
</html>