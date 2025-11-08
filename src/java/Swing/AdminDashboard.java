package swing;

import javax.swing.*;
import java.awt.GridLayout;

public class AdminDashboard extends JFrame {

    public AdminDashboard() {
        setTitle("Admin Dashboard");
        setSize(400, 300);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setLocationRelativeTo(null);
        setLayout(new GridLayout(3, 1, 10, 10));

        JButton addRoomButton = new JButton("Add/Manage Rooms");
        JButton viewBookingsButton = new JButton("View All Bookings");
        JButton exitButton = new JButton("Exit");

        addRoomButton.addActionListener(e -> {
            new AddRoomForm().setVisible(true);
        });

        viewBookingsButton.addActionListener(e -> {
            new ViewBookingForm().setVisible(true);
        });

        exitButton.addActionListener(e -> System.exit(0));

        add(addRoomButton);
        add(viewBookingsButton);
        add(exitButton);
    }
}
