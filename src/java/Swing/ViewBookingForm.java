package swing;

import dao.BookingDAO;
import model.Booking;
import java.util.List;
import javax.swing.*;
import javax.swing.table.DefaultTableModel;

public class ViewBookingForm extends JFrame {
    private JTable bookingsTable;
    private DefaultTableModel tableModel;
    private BookingDAO bookingDAO = new BookingDAO();

    public ViewBookingForm() {
        setTitle("All Bookings");
        setSize(800, 500);
        setLocationRelativeTo(null);

        String[] columnNames = {"ID", "User Name", "Room", "Check-in", "Check-out", "Status"};
        tableModel = new DefaultTableModel(columnNames, 0);
        bookingsTable = new JTable(tableModel);
        
        add(new JScrollPane(bookingsTable));
        
        loadBookings();
    }
    
    private void loadBookings() {
        tableModel.setRowCount(0);
        List<Booking> bookings = bookingDAO.getAllBookings();
        for (Booking b : bookings) {
            Object[] row = {
                b.getId(),
                b.getRoomType(), // Re-used field for user name in DAO
                b.getRoomNumber(),
                b.getCheckIn(),
                b.getCheckOut(),
                b.getStatus()
            };
            tableModel.addRow(row);
        }
    }
}