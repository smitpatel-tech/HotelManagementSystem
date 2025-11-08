package dao;

import model.Booking;
import model.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    private Connection conn = DBConnection.getConnection();
    private RoomDAO roomDAO = new RoomDAO();

    // Create a new booking
    public boolean createBooking(Booking booking) {
        String sql = "INSERT INTO bookings (user_id, room_id, check_in, check_out, status) VALUES (?, ?, ?, ?, 'active')";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, booking.getUserId());
            stmt.setInt(2, booking.getRoomId());
            stmt.setDate(3, booking.getCheckIn());
            stmt.setDate(4, booking.getCheckOut());

            int rows = stmt.executeUpdate();
            if (rows > 0) {
                // Update room status to 'booked'
                return roomDAO.updateRoomStatus(booking.getRoomId(), "booked");
            }
            return false;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get all bookings for a specific user
    public List<Booking> getBookingsByUserId(int userId) {
        List<Booking> bookings = new ArrayList<>();
        // Join with rooms table to get room details
        String sql = "SELECT b.*, r.room_number, r.type FROM bookings b "
                + "JOIN rooms r ON b.room_id = r.id WHERE b.user_id = ?";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Booking booking = new Booking();
                booking.setId(rs.getInt("id"));
                booking.setUserId(rs.getInt("user_id"));
                booking.setRoomId(rs.getInt("room_id"));
                booking.setCheckIn(rs.getDate("check_in"));
                booking.setCheckOut(rs.getDate("check_out"));
                booking.setStatus(rs.getString("status"));
                // Add room details from JOIN
                booking.setRoomNumber(rs.getString("room_number"));
                booking.setRoomType(rs.getString("type"));
                bookings.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    // Cancel a booking
    public boolean cancelBooking(int bookingId) {
        // First, get the room_id from the booking
        int roomId = -1;
        String findRoomSql = "SELECT room_id FROM bookings WHERE id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(findRoomSql)) {
            stmt.setInt(1, bookingId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                roomId = rs.getInt("room_id");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }

        // Now, update the booking status
        String sql = "UPDATE bookings SET status = 'cancelled' WHERE id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, bookingId);
            int rows = stmt.executeUpdate();

            if (rows > 0 && roomId != -1) {
                // Update room status back to 'available'
                return roomDAO.updateRoomStatus(roomId, "available");
            }
            return false;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get all bookings (for admin)
    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT b.*, r.room_number, u.name FROM bookings b "
                + "JOIN rooms r ON b.room_id = r.id "
                + "JOIN users u ON b.user_id = u.id";

        try (Statement stmt = conn.createStatement(); ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Booking booking = new Booking();
                booking.setId(rs.getInt("id"));
                booking.setUserId(rs.getInt("user_id"));
                booking.setRoomId(rs.getInt("room_id"));
                booking.setCheckIn(rs.getDate("check_in"));
                booking.setCheckOut(rs.getDate("check_out"));
                booking.setStatus(rs.getString("status"));
                booking.setRoomNumber(rs.getString("room_number"));
                // We'll reuse the roomType field to store the user's name for the admin view
                booking.setRoomType(rs.getString("name")); // Using roomType field for user name
                bookings.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
}
