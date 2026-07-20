<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, mypackage.Event" %>
<%
    String activeSection = (String) request.getAttribute("activeSection");
    if (activeSection == null) activeSection = "myDashboard";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Events</title>
    <style>
        body { margin:0; font-family: Arial, sans-serif; background:#f0f4f7; }
        .dashboard-container { display:flex; height:100vh; }
        .sidebar { width:240px; background:#2c3e50; color:#fff; padding:20px; }
        .sidebar h2 { text-align:center; margin-bottom:20px; }
        .sidebar a { display:block; color:#ecf0f1; padding:10px; text-decoration:none; margin:8px 0; border-radius:5px; cursor:pointer; }
        .sidebar a:hover { background:#34495e; }
        .main-content { flex:1; padding:30px; overflow-y:auto; }
        .header { font-size:28px; font-weight:bold; margin-bottom:20px; }
        .event-form { background:#fff; padding:20px; border-radius:10px; max-width:600px; box-shadow:0 0 10px rgba(0,0,0,0.1); }
        .event-form input, .event-form textarea { width:100%; padding:10px; margin:10px 0; border-radius:5px; border:1px solid #ccc; }
        .event-form button { background:#27ae60; color:#fff; padding:12px 20px; border:none; border-radius:5px; cursor:pointer; }
        .event-form button:hover { background:#1e8449; }
        .event-list { display:grid; grid-template-columns: repeat(auto-fill,minmax(260px,1fr)); gap:20px; margin-top:20px; }
        .card { background:#fff; padding:15px; border-radius:10px; box-shadow:0 0 10px rgba(0,0,0,0.1); position:relative; }
        .card img { width:100%; height:150px; object-fit:cover; border-radius:8px; }
        .card h3 { margin:10px 0; }
        .card .loc { font-size:14px; color:#555; margin-bottom:5px; }
        .card form { display:inline-block; margin-right:5px; }
        .card button { padding:5px 10px; border:none; border-radius:5px; cursor:pointer; }
        .edit-btn { background:#2980b9; color:#fff; }
        .delete-btn { background:#c0392b; color:#fff; }
        .no-events { font-size:18px; color:#555; margin-top:20px; }
        .refresh-btn { margin-top:15px; padding:8px 12px; background:#2980b9; color:#fff; border:none; border-radius:5px; cursor:pointer; }
        .refresh-btn:hover { background:#1f618d; }
    </style>
</head>
<body>

<div class="dashboard-container">

    <div class="sidebar">
    <h2>Dashboard</h2>
    <a onclick="showSection('myDashboard')">My Dashboard</a>
    <a onclick="showSection('addEvent')">Add Event</a>
    <a onclick="window.location.href='FetchEvent'">My Events</a>
</div>

    <div class="main-content">

        <div id="myDashboard" style="display:none;">
            <div class="header">Welcome to Your Dashboard</div>
            <p style="font-size:18px;">Here you can manage your events and activities.</p>
        </div>

        <div id="addEvent" style="display:none;">
            <div class="header">Add New Event</div>
            <form class="event-form" action="AddEvent" method="post" enctype="multipart/form-data">
                <input type="text" name="title" placeholder="Event Title" required>
                <textarea name="description" placeholder="Event Description" rows="4" required></textarea>
                <input type="date" name="date" required>
                <input type="time" name="time" required>
                <input type="text" name="location" placeholder="Location" required>
                <input type="file" name="image" accept="image/*" required>
                <button type="submit">Save Event</button>
            </form>
        </div>

        <div id="allEvents" style="display:none;">
            <div class="header">My Events</div>
            <button class="refresh-btn" onclick="window.location.href='FetchEvent'">Refresh My Events</button>
            <div class="event-list">
                <%
                    List<Event> events = (List<Event>) request.getAttribute("events");
                    if(events != null && !events.isEmpty()){
                        for(Event e : events){
                %>
                <div class="card">
                    <img src="<%= e.getImagePath() %>" alt="Event Image">
                    <h3><%= e.getTitle() %></h3>
                    <div class="loc">Location: <%= e.getLocation() %></div>
                    <p>Date: <%= e.getDate() %></p>
                    <p>Time: <%= e.getTime() %></p>

                    <form action="editEvent.jsp" method="get">
                        <input type="hidden" name="id" value="<%= e.getId() %>">
                        <button type="submit" class="edit-btn">Edit</button>
                    </form>

                    <form action="DeleteEvent" method="post" onsubmit="return confirm('Are you sure you want to delete this event?');">
                        <input type="hidden" name="id" value="<%= e.getId() %>">
                        <button type="submit" class="delete-btn">Delete</button>
                    </form>
                </div>
                <%
                        }
                    } else {
                %>
                <p class="no-events">No events created by you.</p>
                <%
                    }
                %>
            </div>
        </div>

    </div>
</div>

<script>
function showSection(id){
    document.getElementById('myDashboard').style.display = 'none';
    document.getElementById('addEvent').style.display = 'none';
    document.getElementById('allEvents').style.display = 'none';
    document.getElementById(id).style.display = 'block';
}

window.onload = function() {
    showSection('<%= activeSection %>');
};
</script>

</body>
</html>