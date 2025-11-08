package servlet;

import dao.RoomDAO;
import model.Room;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private RoomDAO roomDAO = new RoomDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");

        if ("addRoom".equals(action)) {
            String roomNumber = request.getParameter("roomNumber");
            String type = request.getParameter("type");
            double price = Double.parseDouble(request.getParameter("price"));
            
            Room room = new Room();
            room.setRoomNumber(roomNumber);
            room.setType(type);
            room.setPrice(price);
            
            roomDAO.addRoom(room);
        }
        
        response.sendRedirect("admin.jsp");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("deleteRoom".equals(action)) {
            int roomId = Integer.parseInt(request.getParameter("roomId"));
            roomDAO.deleteRoom(roomId);
        }
        
        response.sendRedirect("admin.jsp");
    }
}