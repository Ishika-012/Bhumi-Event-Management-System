<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, mypackage.Event" %>

<%
    // If the request doesn't have events yet, call the servlet
    if (request.getAttribute("events") == null) {
        response.sendRedirect("FetchEvent");
        return; // stop further processing until servlet populates data
    }

    List<Event> list = (List<Event>) request.getAttribute("events");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Volunteer Events</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>

    body {
        margin: 0;
        padding: 0;
        font-family: "Segoe UI", sans-serif;
        background: linear-gradient(#e8f9f0, #ffffff);
    }

    .header-bar {
        background: #2e7d32;
        color: #fff;
        padding: 18px;
        font-size: 26px;
        font-weight: 600;
        text-align: center;
        letter-spacing: 1px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.2);
    }

    .event-container {
        padding: 30px;
        max-width: 1200px;
        margin: auto;
    }

    .event-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
        gap: 25px;
    }

    .event-card {
        background: #ffffff;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0,0,0,0.12);
        transition: 0.25s;
        border: 2px solid transparent;
    }

    .event-card:hover {
        transform: translateY(-5px);
        border-color: #66bb6a;
    }

    .event-card img {
        width: 100%;
        height: 160px;
        object-fit: cover;
        border-bottom: 2px solid #c8e6c9;
    }

    .event-body {
        padding: 18px;
    }

    .event-title {
        font-size: 20px;
        font-weight: 700;
        color: #2e7d32;
        margin-bottom: 10px;
    }

    .event-info {
        font-size: 14px;
        margin: 5px 0;
        color: #444;
    }

    .register-btn {
        margin-top: 12px;
        display: block;
        width: 100%;
        padding: 10px;
        border: none;
        background: #43a047;
        color: #fff;
        font-size: 16px;
        border-radius: 6px;
        cursor: pointer;
        transition: 0.25s;
    }

    .register-btn:hover {
        background: #2e7d32;
    }

</style>
</head>

<body>

<div class="header-bar">🌿 Volunteer Event Center</div>

<div class="event-container">

    <h2 style="color:#1b5e20;">Available Events</h2>

    <div class="event-grid">

        <%
            List<Event> events = (List<Event>) request.getAttribute("events");
            if(events != null && !events.isEmpty()){
                for(Event e : events){
        %>

        <div class="event-card">
            <img src="<%= e.getImagePath() %>" alt="Event Image">

            <div class="event-body">

                <div class="event-title"><%= e.getTitle() %></div>

                <div class="event-info">
                    📍 <b>Location:</b> <%= e.getLocation() %>
                </div>
                <div class="event-info">
                    📅 <b>Date:</b> <%= e.getDate() %>
                </div>
                <div class="event-info">
                    ⏰ <b>Time:</b> <%= e.getTime() %>
                </div>

                <!-- Register Button -->
                <form action="registerForm.jsp" method="post">
                    <input type="hidden" name="eventId" value="<%= e.getId() %>">
                    <button type="submit" class="register-btn">Register</button>
                </form>

            </div>
        </div>

        <%  } } else { %>

        <p style="font-size:18px; color:#555;">No events available right now.</p>

        <% } %>

    </div>
</div>

</body>
</html>