	package mypackage;
	
	import java.io.InputStream;
	import java.nio.file.Files;
	import java.nio.file.Path;
	import java.sql.Connection;
	import java.sql.DriverManager;
	import java.util.Properties;
	
	import jakarta.servlet.ServletContext;
	
	public class DATABASE {
	
	    private static String USER;
	    private static String PASS;
	    private static String HOST;
	    private static int PORT;
	    private static String DATABASE;
	
	    static {
	        try {
	            Properties prop = new Properties();
	
	            InputStream input = DATABASE.class.getClassLoader()
	                    .getResourceAsStream("db.properties");
	
	            if (input == null) {
	                throw new RuntimeException("db.properties file not found!");
	            }
	
	            prop.load(input);
	
	            HOST = prop.getProperty("host");
	            PORT = Integer.parseInt(prop.getProperty("port"));
	            DATABASE = prop.getProperty("database");
	            USER = prop.getProperty("user");
	            PASS = prop.getProperty("pass");
	
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	
	    public static Connection getConnection(ServletContext servletContext) throws Exception {
	
	        // Path of ca.pem inside web app
	        String relativePath = "/WEB-INF/ssl/ca.pem";
	        String caPath = servletContext.getRealPath(relativePath);
	
	        if (caPath == null || !Files.exists(Path.of(caPath))) {
	            throw new RuntimeException("ca.pem NOT FOUND at: " + relativePath);
	        }
	
	        String url = "jdbc:mysql://" + HOST + ":" + PORT + "/" + DATABASE
	                + "?sslMode=REQUIRED&trustServerCertificate=true";
	        
	        System.out.println("HOST=" + HOST + " PORT=" + PORT + " DB=" + DATABASE + " USER=" + USER);
	
	        Class.forName("com.mysql.cj.jdbc.Driver");
	
	        return DriverManager.getConnection(url, USER, PASS);
	    }
	}