package mypackage;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/UpdateEvent")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,
                 maxFileSize = 1024 * 1024 * 10,
                 maxRequestSize = 1024 * 1024 * 50)
public class EditEvent extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Folder to store uploaded images
    private static final String IMAGE_UPLOAD_DIR = 
        "C:\\Users\\Ishik\\eclipse-workspace\\DemoPractice\\src\\main\\webapp\\event_images";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get parameters from form
        int eventId = Integer.parseInt(request.getParameter("eventId"));
        String title = request.getParameter("title");
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String location = request.getParameter("location");

        // Handle image upload
        Part imagePart = request.getPart("image");
        String newImagePath = null;

        if (imagePart != null && imagePart.getSize() > 0) {
            String fileName = Path.of(imagePart.getSubmittedFileName()).getFileName().toString();

            File uploadDir = new File(IMAGE_UPLOAD_DIR);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            File file = new File(uploadDir, fileName);
            imagePart.write(file.getAbsolutePath());

            newImagePath = "event_images/" + fileName;
        }

        // Update database
        String sql;
        if (newImagePath != null) {
            sql = "UPDATE EVENT SET EVENT_NAME=?, DATE_OF_EVENT=?, START_TIME=?, location=?, IMG_PATH=? WHERE EVENT_ID=?";
        } else {
            sql = "UPDATE EVENT SET EVENT_NAME=?, DATE_OF_EVENT=?, START_TIME=?, location=? WHERE EVENT_ID=?";
        }

        try (Connection conn = DATABASE.getConnection(getServletContext());
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, title);
            ps.setString(2, date);
            ps.setString(3, time);
            ps.setString(4, location);

            if (newImagePath != null) {
                ps.setString(5, newImagePath);
                ps.setInt(6, eventId);
            } else {
                ps.setInt(5, eventId);
            }

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("FetchEvent"); // Redirect to all events after update
            } else {
                response.getWriter().println("Error: Event not updated!");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
