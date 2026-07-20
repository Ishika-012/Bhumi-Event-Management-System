package mypackage;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.Path;
import java.sql.*;

@WebServlet("/AddEvent")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,  
                 maxFileSize = 1024 * 1024 * 10,       
                 maxRequestSize = 1024 * 1024 * 50)
public class AddEvent extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String IMAGE_UPLOAD_DIR =
            "C:\\Users\\Ishik\\eclipse-workspace\\DemoPractice\\src\\main\\webapp\\event_images";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"Organizer".equals(session.getAttribute("type"))) {
            response.getWriter().println("Error: You are not authorized to add events.");
            return;
        }

        String title = request.getParameter("title");
        String description = request.getParameter("description"); // Optional
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String location = request.getParameter("location");

        Integer orgId = (Integer) session.getAttribute("userId");
        if (orgId == null) {
            response.getWriter().println("User ID not found in session.");
            return;
        }

        Part imagePart = request.getPart("image");
        String fileName = Path.of(imagePart.getSubmittedFileName()).getFileName().toString();

        File uploadDir = new File(IMAGE_UPLOAD_DIR);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        File file = new File(uploadDir, fileName);
        imagePart.write(file.getAbsolutePath());

        String imagePath = "event_images/" + fileName;

        String sql = "INSERT INTO EVENT (O_ID, EVENT_NAME, DATE_OF_EVENT, location, START_TIME, IMG_PATH, created_at) "
                   + "VALUES (?, ?, ?, ?, ?, ?, NOW())";

        try (Connection conn = DATABASE.getConnection(getServletContext());
             PreparedStatement ps = conn.prepareStatement(sql)) {

        	ps.setInt(1, orgId);
        	ps.setString(2, title);
        	ps.setDate(3, java.sql.Date.valueOf(date));
        	ps.setString(4, location);
        	ps.setTime(5, java.sql.Time.valueOf(time + ":00"));
        	ps.setString(6, imagePath);

            ps.executeUpdate();

            response.sendRedirect("FetchEvent"); 

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
