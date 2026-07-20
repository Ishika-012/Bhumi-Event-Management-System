package mypackage;

import jakarta.servlet.http.HttpSession;


import jakarta.servlet.ServletException;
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
 * Servlet implementation class DemoServlet
 */
@WebServlet("/DemoServlet")
public class DemoServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()     */
    public DemoServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
/*		response.setContentType("text/html");
		String n = request.getParameter("name");
		
		//Cannot use System.out.println() because it prints on the console not on UI
		//Print writer can be used to print anything on UI after making its object
		PrintWriter output = response.getWriter();
		output.print("<h1>Hello " + n+ "</h1>");
		*/
		
		
		String fname = request.getParameter("name");
	    String emailId = request.getParameter("email");
	    String password = request.getParameter("pass");
	    String type = request.getParameter("type");

	    HttpSession session = request.getSession(true);

	    try (Connection conn = DATABASE.getConnection(getServletContext())) {

	        // Check if email already exists
	        String checkSql = "SELECT ID FROM User WHERE EMAIL = ?";
	        PreparedStatement psCheck = conn.prepareStatement(checkSql);
	        psCheck.setString(1, emailId);
	        ResultSet rsCheck = psCheck.executeQuery();

	        if (rsCheck.next()) {
	            // Email already registered — don't touch session, just bounce back
	            response.sendRedirect("Signin.jsp?error=emailExists");
	            return;
	        }

	        // Insert user into User table
	        String sqlUser = "INSERT INTO User (USERNAME, EMAIL, PASSWORD, TYPE) VALUES (?, ?, ?, ?)";
	        PreparedStatement psUser = conn.prepareStatement(sqlUser, PreparedStatement.RETURN_GENERATED_KEYS);
	        psUser.setString(1, fname);
	        psUser.setString(2, emailId);
	        psUser.setString(3, password);
	        psUser.setString(4, type);

	        int rows = psUser.executeUpdate();

	        ResultSet rs = psUser.getGeneratedKeys();
	        int userId = 0;
	        if (rs.next()) {
	            userId = rs.getInt(1);
	        }

	        if (rows > 0) {
	            System.out.println("User inserted successfully! ID = " + userId);

	            // Only set session attributes AFTER successful insert
	            session.setAttribute("fname", fname);
	            session.setAttribute("email", emailId);
	            session.setAttribute("type", type);
	            session.setAttribute("userId", userId);

	            // Prevent caching
	            response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
	            response.setHeader("Pragma", "no-cache");
	            response.setDateHeader("Expires", 0);

	            // Redirect based on user type
	            if ("Organizer".equalsIgnoreCase(type)) {
	                response.sendRedirect("Oprofile.jsp");   // confirm this matches your actual filename
	            } else {
	                response.sendRedirect("home.jsp");
	            }
	            return;

	        } else {
	            System.out.println("Failed to insert user.");
	            response.sendRedirect("Signin.jsp?error=true");
	            return;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	        response.sendRedirect("Signin.jsp?error=serverError");
	        return;
	    }
	}
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
