package mypackage;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // REGid from Login Session
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        if (userId == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        String Uname = request.getParameter("username");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String gender = request.getParameter("gender");
        String dob = request.getParameter("dob");
        String bloodGrp = request.getParameter("blood_group");
        String state = request.getParameter("state");
        String city = request.getParameter("city");
        String qna1 = request.getParameter("experience");
        String qna2 = request.getParameter("reason");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DATABASE.getConnection(getServletContext());

            String sql = "INSERT INTO Register (REGid, USERNAME, YOUREMAIL, GENDER, CONTACT, DOB, CITY, STATE, QNA1, QNA2, BLOOD_GROUP) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            ps = conn.prepareStatement(sql);

            ps.setInt(1, userId);
            ps.setString(2, Uname);
            ps.setString(3, email);
            ps.setString(4, gender);
            ps.setString(5, contact);
            ps.setString(6, dob);
            ps.setString(7, city);
            ps.setString(8, state);
            ps.setString(9, qna1);
            ps.setString(10, qna2);
            ps.setString(11, bloodGrp);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                System.out.println("Volunteer Registered Successfully!");
                response.sendRedirect("home.jsp"); // success
            } 
            
            else {
                response.sendRedirect("Signin.jsp"); // failed insert
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("Signin.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Signin.jsp");

        } finally {
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }
    }
}
