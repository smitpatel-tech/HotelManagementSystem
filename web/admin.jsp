<%@page import="java.util.List"%>
<%@page import="model.Room"%>
<%@page import="dao.RoomDAO"%>
<%@page import="model.Booking"%>
<%@page import="dao.BookingDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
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
        h1, h2, h3 {
            color: #343a40;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 10px;
        }
        form {
            max-width: none;
            margin: 20px 0;
            padding: 20px;
            background-color: #fdfdfd;
            border: 1px solid #eee;
            border-radius: 8px;
        }
        form input[type="text"],
        form input[type="number"] {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            margin-right: 10px;
        }
        form input[type="submit"] {
            background-color: #007bff;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
            transition: background-color 0.3s;
        }
        form input[type="submit"]:hover {
            background-color: #0056b3;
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
            border: none;
            border-radius: 4px;
            text-decoration: none;
            cursor: pointer;
            text-align: center;
        }
        .btn-danger {
            background-color: #dc3545;
        }
        .btn-danger:hover {
            background-color: #c82333;
        }
    </style>
    
</head>
<body>
    <div class="navbar">
        <a href="admin.jsp" class="logo">Admin Panel</a>
        <div class="nav-links">
            <span class="nav-user">Welcome, Admin</span>
            <a href="logout.jsp">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <h2>Admin Dashboard</h2>
        
        <h3>Add New Room</h3>
        <form action="admin" method="post">
            <input type="hidden" name="action" value="addRoom">
            <label>Room Number:</label>
            <input type="text" name="roomNumber" required>
            <label>Type:</label>
            <input type="text" name="type" required> (e.g., Single, Double)
            <label>Price:</label>
            <input type="number" step="0.01" name="price" required>
            <input type="submit" value="Add Room">
        </form>
        
        <hr/>
        
        <h3>Manage Rooms</h3>
        <%
            RoomDAO roomDAO = new RoomDAO();
            List<Room> rooms = roomDAO.getAllRooms();
        %>
        <table>
            <tr>
                <th>ID</th>
                <th>Room Number</th>
                <th>Type</th>
                <th>Price</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <% for(Room room : rooms) { %>
            <tr>
                <td><%= room.getId() %></td>
                <td><%= room.getRoomNumber() %></td>
                <td><%= room.getType() %></td>
                <td>$<%= String.format("%.2f", room.getPrice()) %></td>
                <td><%= room.getStatus() %></td>
                <td>
                    <a href="admin?action=deleteRoom&roomId=<%= room.getId() %>"
                       class="btn btn-danger"
                       onclick="return confirm('Delete this room?');">Delete</a>
                </td>
            </tr>
            <% } %>
        </table>
        
        <hr/>
        
        <h3>All Bookings</h3>
        <%
            BookingDAO bookingDAO = new BookingDAO();
            List<Booking> bookings = bookingDAO.getAllBookings();
        %>
        <table>
            <tr>
                <th>Booking ID</th>
                <th>User Name</th>
                <th>Room Number</th>
                <th>Check-in</th>
                <th>Check-out</th>
                <th>Status</th>
            </tr>
            <% for(Booking b : bookings) { %>
            <tr>
                <td><%= b.getId() %></td>
                <td><%= b.getRoomType() %></td>
                <td><%= b.getRoomNumber() %></td>
                <td><%= b.getCheckIn() %></td>
                <td><%= b.getCheckOut() %></td>
                <td><%= b.getStatus() %></td>
            </tr>
            <% } %>
        </table>
        
    </div>
</body>
</html>