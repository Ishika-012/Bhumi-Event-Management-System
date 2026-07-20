package mypackage;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

@WebServlet("/Test")
public class Test extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {

        resp.setContentType("text/plain");
        PrintWriter out = resp.getWriter();

        out.println("Connecting to Aiven MySQL...");

        try {
            Connection conn = DATABASE.getConnection(getServletContext());
            out.println("Connection successful!");

            Statement st = conn.createStatement();
            ResultSet rs = st.executeQuery("SELECT NOW() AS time");

            if (rs.next()) {
                out.println("MySQL Time: " + rs.getString("time"));
            }

            rs.close();
            st.close();
            conn.close();

        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
            e.printStackTrace(out);
        }
    }
}