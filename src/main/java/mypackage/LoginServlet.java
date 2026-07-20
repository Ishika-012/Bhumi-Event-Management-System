package mypackage;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.ResultSet;
/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    String emailId = request.getParameter("email");
	    String password = request.getParameter("pass");

	    HttpSession session = request.getSession(true);

	    try (Connection conn = DATABASE.getConnection(getServletContext())) {

	        String sql = "SELECT ID, USERNAME, EMAIL, TYPE FROM User WHERE EMAIL = ? AND PASSWORD = ?";

	        try (PreparedStatement ps = conn.prepareStatement(sql)) {
	            ps.setString(1, emailId);
	            ps.setString(2, password);
	            
	            System.out.println("Checking email=" + emailId + " password=" + password);

	            try (ResultSet rs = ps.executeQuery()) {

	                if (rs.next()) {
	                    // Credentials matched 
	                    int userId = rs.getInt("ID");
	                    String fname = rs.getString("USERNAME");
	                    String type = rs.getString("TYPE");

	                    session.setAttribute("userId", userId);
	                    session.setAttribute("fname", fname);
	                    session.setAttribute("email", emailId);
	                    session.setAttribute("type", type);

	                    System.out.println("Login successful for userId = " + userId);

	                    response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
	                    response.setHeader("Pragma", "no-cache");
	                    response.setDateHeader("Expires", 0);
	                    response.sendRedirect("home.jsp");

	                } else {
	                    // No match — invalid credentials
	                    System.out.println("Login failed for email = " + emailId);
	                    session.setAttribute("loginError", "Invalid email or password");
	                    response.sendRedirect("index.jsp");
	                }
	            }
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	        session.setAttribute("loginError", "Something went wrong. Please try again.");
	        response.sendRedirect("index.jsp");
	    }
	}

}
