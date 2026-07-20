<%@ page import="java.time.*" %>
<%@ page import="java.time.format.DateTimeFormatter" %>

<%
    String eventDateStr = rs.getString("event_date"); // yyyy-MM-dd
    String eventTimeStr = rs.getString("event_time"); // HH:mm:ss

    // Combine date and time
    String dateTimeStr = eventDateStr + " " + eventTimeStr;

    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
    LocalDateTime eventDateTime = LocalDateTime.parse(dateTimeStr, formatter);

    LocalDateTime currentDateTime = LocalDateTime.now();
%>

<% if(currentDateTime.isAfter(eventDateTime)) { %>
    
    <!-- Event Expired -->
    <button class="btn btn-danger" disabled>Event Closed</button>

<% } else { %>

    <!-- Active Event -->
    <form action="RegisterServlet" method="post">
        <input type="hidden" name="eventId" value="<%= rs.getInt("id") %>">
        <button type="submit" class="btn btn-success">Register</button>
    </form>

<% } %>