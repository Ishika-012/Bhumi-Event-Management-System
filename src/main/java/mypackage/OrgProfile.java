package mypackage;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/OrgProfile")
public class OrgProfile extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        // Only organizers can add profile
        String type = (String) session.getAttribute("type");
        if (!"Organizer".equalsIgnoreCase(type)) {
            response.getWriter().println("Only organizers can create a profile.");
            return;
        }

        // OrgID from session
        Integer orgId = (Integer) session.getAttribute("userId");
        if (orgId == null) {
            response.getWriter().println("User ID not found in session.");
            return;
        }

        // Get form data
        String orgName = request.getParameter("orgName");
        String orgEmail = request.getParameter("orgEmail");
        String orgContact = request.getParameter("orgContact");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String description = request.getParameter("description");
        String link = request.getParameter("link");

        try (Connection conn = DATABASE.getConnection(getServletContext());
             PreparedStatement ps = conn.prepareStatement(
                     "INSERT INTO OrgProfile (OrgID, ORG_NAME, ORG_EMAIL, ORG_CONTACT, CITY, STATE, DESCRIPITION, LINK, created_at) " +
                             "VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW())")) {

            ps.setInt(1, orgId);
            ps.setString(2, orgName);
            ps.setString(3, orgEmail);
            ps.setString(4, orgContact);
            ps.setString(5, city);
            ps.setString(6, state);
            ps.setString(7, description);
            ps.setString(8, link);

            ps.executeUpdate();
            response.sendRedirect("home.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
