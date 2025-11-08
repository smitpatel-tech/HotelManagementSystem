<%@page import="java.util.List"%>
<%@page import="model.Room"%>
<%@page import="dao.RoomDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Available Rooms</title>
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
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        table th, table td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }
        table th {
            background-color: #343a40;
            color: white;
            font-weight: 600;
        }
        table tr:nth-child(even) {
            background-color: #f8f8f8;
        }
        table tr:hover {
            background-color: #f1f1f1;
        }
        .btn {
            display: inline-block;
            padding: 10px 18px;
            font-size: 15px;
            font-weight: 600;
            color: #fff;
            background-color: #007bff;
            border: none;
            border-radius: 4px;
            text-decoration: none;
            cursor: pointer;
            text-align: center;
            transition: background-color 0.3s;
        }
        .btn:hover {
            background-color: #0056b3;
        }
        .btn-success {
            background-color: #28a745;
        }
        .btn-success:hover {
            background-color: #218838;
        }
    </style>
    
</head>
<body>
    <jsp:useBean id="user" scope="session" class="model.User" />

    <div class="navbar">
        <a href="index.jsp" class="logo">HotelBooking</a>
        <div class="nav-links">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <span class="nav-user">Welcome, ${sessionScope.user.name}</span>
                    <a href="myBookings.jsp">My Bookings</a>
                    <a href="logout.jsp">Logout</a>
                </c:when>
                <c:otherwise>
                    <a href="login.jsp">Login</a>
                    <a href="register.jsp">Register</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    
    <div class="container">
        <h2>Available Rooms</h2>
        
        <%
            RoomDAO roomDAO = new RoomDAO();
            List<Room> rooms = roomDAO.getAllAvailableRooms();
        %>
        
        <table>
            <tr>
                <th>Room Number</th>
                <th>Type</th>
                <th>Price (per night)</th>
                <th>Action</th>
            </tr>
            <% for(Room room : rooms) { %>
            <tr>
                <td><%= room.getRoomNumber() %></td>
                <td><%= room.getType() %></td>
                <td>$<%= String.format("%.2f", room.getPrice()) %></td>
                <td>
                    <a href="booking.jsp?roomId=<%= room.getId() %>&roomNumber=<%= room.getRoomNumber() %>" class="btn btn-success">Book Now</a>
                </td>
            </tr>
            <% } %>
        </table>
    </div>

</body>
</html>