<%@ page import="java.sql.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="java.io.*" %>

<%
    String eventId = request.getParameter("id");
    if(eventId == null){
        out.print("Invalid Event ID");
        return;
    }

    String title = "", description = "", date = "", image = "";
    
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/yourdb","root","yourpassword");

        PreparedStatement ps = con.prepareStatement("SELECT * FROM events WHERE id=?");
        ps.setString(1, eventId);
        ResultSet rs = ps.executeQuery();
        
        if(rs.next()){
            title = rs.getString("title");
            description = rs.getString("description");
            date = rs.getString("date");
            image = rs.getString("image");
        } else {
            out.print("Event not found");
            return;
        }

    } catch(Exception e){
        out.print(e);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Event</title>
    <style>
        body { font-family: Arial; padding: 20px; }
        .container { width: 500px; margin: auto; }
        input, textarea { width: 100%; margin-bottom: 10px; padding: 10px; }
        img { width: 200px; height: auto; margin-bottom: 10px; border-radius: 8px; }
        button { padding: 12px; background: #007bff; border: none; color: white; cursor: pointer; width: 100%; }
        button:hover { background: #0056b3; }
    </style>
</head>

<body>
<div class="container">
    <h2>Edit Event</h2>
    
    <form action="EditEvent" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="<%=eventId%>">

        <label>Title</label>
        <input type="text" name="title" value="<%=title%>" required>

        <label>Description</label>
        <textarea name="description" rows="4" required><%=description%></textarea>

        <label>Date</label>
        <input type="date" name="date" value="<%=date%>" required>

        <label>Current Image</label><br>
        <img src="event_images/<%=image%>" alt="Current Image"><br>

        <label>Upload New Image (optional)</label>
        <input type="file" name="image">

        <input type="hidden" name="oldImage" value="<%=image%>">

        <button type="submit">Update Event</button>
    </form>
</div>
</body>
</html>
