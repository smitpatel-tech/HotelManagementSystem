package swing;

import dao.RoomDAO;
import model.Room;
import javax.swing.*;
import java.awt.event.ActionEvent;
import java.util.List;
import javax.swing.table.DefaultTableModel;

public class AddRoomForm extends JFrame {

    private RoomDAO roomDAO = new RoomDAO();
    private JTable roomTable;
    private DefaultTableModel tableModel;

    public AddRoomForm() {
        setTitle("Manage Rooms");
        setSize(600, 400);
        setLocationRelativeTo(null);

        // Form Panel
        JPanel formPanel = new JPanel();
        JTextField roomNumField = new JTextField(10);
        JTextField typeField = new JTextField(10);
        JTextField priceField = new JTextField(5);
        JButton addButton = new JButton("Add Room");

        formPanel.add(new JLabel("Number:"));
        formPanel.add(roomNumField);
        formPanel.add(new JLabel("Type:"));
        formPanel.add(typeField);
        formPanel.add(new JLabel("Price:"));
        formPanel.add(priceField);
        formPanel.add(addButton);

        // Table Panel
        String[] columnNames = {"ID", "Number", "Type", "Price", "Status"};
        tableModel = new DefaultTableModel(columnNames, 0);
        roomTable = new JTable(tableModel);
        JScrollPane scrollPane = new JScrollPane(roomTable);

        // Add components
        add(formPanel, "North");
        add(scrollPane, "Center");

        // Add button listener
        addButton.addActionListener((ActionEvent e) -> {
            Room room = new Room();
            room.setRoomNumber(roomNumField.getText());
            room.setType(typeField.getText());
            room.setPrice(Double.parseDouble(priceField.getText()));

            if (roomDAO.addRoom(room)) {
                JOptionPane.showMessageDialog(this, "Room Added!");
                loadRooms(); // Refresh table
            } else {
                JOptionPane.showMessageDialog(this, "Failed to add room.");
            }
        });

        loadRooms();
    }

    private void loadRooms() {
        // Clear existing rows
        tableModel.setRowCount(0);
        List<Room> rooms = roomDAO.getAllRooms();
        for (Room room : rooms) {
            Object[] row = {
                room.getId(),
                room.getRoomNumber(),
                room.getType(),
                room.getPrice(),
                room.getStatus()
            };
            tableModel.addRow(row);
        }
    }
}
