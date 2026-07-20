package mypackage;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/FetchEvent")
public class FetchEvent extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get session info
        HttpSession session = request.getSession(false);
        String userType = null;
        Integer userId = null;

        if (session != null) {
            userType = (String) session.getAttribute("type");
            Object idObj = session.getAttribute("userId");
            if (idObj instanceof Integer) {
                userId = (Integer) idObj;
            } else if (idObj instanceof String) {
                userId = Integer.parseInt((String) idObj); // in case it was stored as String
            }
        }

        List<Event> events = new ArrayList<>();
        String sql;

        // Only fetch events for logged-in organizer
        if ("organizer".equalsIgnoreCase(userType) && userId != null) {
            sql = "SELECT EVENT_ID, EVENT_NAME, DATE_OF_EVENT, START_TIME, location, IMG_PATH " +
                  "FROM EVENT WHERE O_ID = ? ORDER BY created_at DESC";
        } else {
            // Other users see all events
            sql = "SELECT EVENT_ID, EVENT_NAME, DATE_OF_EVENT, START_TIME, location, IMG_PATH " +
                  "FROM EVENT ORDER BY created_at DESC";
        }

        try (Connection conn = DATABASE.getConnection(getServletContext());
             PreparedStatement ps = conn.prepareStatement(sql)) {

            if ("organizer".equalsIgnoreCase(userType) && userId != null) {
                ps.setInt(1, userId);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int id = rs.getInt("EVENT_ID");
                    String title = rs.getString("EVENT_NAME");
                    String date = rs.getString("DATE_OF_EVENT");
                    String time = rs.getString("START_TIME");
                    String location = rs.getString("location");
                    String img = rs.getString("IMG_PATH");

                    events.add(new Event(id, title, date, time, location, img));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Set the filtered list
        request.setAttribute("events", events);
        request.setAttribute("activeSection", "allEvents");
        // Forward to dashboard JSP
        if ("organizer".equalsIgnoreCase(userType)) {
            request.getRequestDispatcher("Dashboard.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("VEvent.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
