<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String name = "Darshana Choudhary";
    String email = "darsh@gmail.com";
    String location = "New Delhi, India";
    int events = 7;

    String badge = "Silver badge";
    int nextTarget = 10;
    int remaining = nextTarget - events;
    int progress = (events * 100) / nextTarget;

    String initials = "";
    for(String p : name.split(" ")) initials += p.charAt(0);
%>

<!DOCTYPE html>
<html>
<head>
<title>Profile</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<style>
body {
    font-family: Arial;
    background: #eae7df;
    margin: 0;
}

/* NAVBAR */
.header {
    display: flex;
    justify-content: space-between;
    padding: 15px 40px;
    background: white;
}

.logo {
    font-size: 22px;
}
.logo span {
    color: green;
    font-weight: bold;
}

.nav a {
    margin: 0 15px;
    text-decoration: none;
    color: #444;
}
.nav a:last-child {
    border: 1px solid green;
    padding: 5px 12px;
    border-radius: 10px;
}

/* CARD */
.card {
    width: 420px;
    margin: 40px auto;
    background: white;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

/* TOP */
.top {
    height: 140px;
    background: repeating-linear-gradient(
        45deg,
        #2e8b57,
        #2e8b57 10px,
        #2c7c50 10px,
        #2c7c50 20px
    );
    position: relative;
}

/* AVATAR */
.avatar {
    width: 90px;
    height: 90px;
    background: #2e8b57;
    border-radius: 50%;
    color: white;
    font-size: 28px;
    display: flex;
    align-items: center;
    justify-content: center;
    border: 5px solid white;
    position: absolute;
    bottom: -45px;
    left: 50%;
    transform: translateX(-50%);
}

/* BADGE ON AVATAR */
.avatar-badge {
    position: absolute;
    bottom: -2px;
    right: -2px;
    width: 28px;
    height: 28px;
    background: #c0c0c0;
    border-radius: 50%;
    border: 2px solid white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 12px;
    color: white;
}

/* CONTENT */
.content {
    padding: 60px 25px 20px;
    text-align: center;
}

.content h2 {
    margin: 5px 0;
}

.sub {
    color: gray;
    font-size: 14px;
}

/* BADGE BOX */
.badge-box {
    margin: 20px 0;
    padding: 15px;
    border-radius: 15px;
    background: #edf6ee;
    border: 1px solid #b7d3b5;
}

/* ALIGNMENT FIX */
.badge-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.badge-left {
    display: flex;
    align-items: center;
    gap: 10px;
    text-align: left;
}

.badge-left h3 {
    margin: 0;          /* remove default spacing */
    line-height: 1.2;
}

.badge-left small {
    margin: 0;
    display: block;
    line-height: 1.2;
    margin-top: 2px;    /* small controlled gap */
}

.events {
    font-size: 28px;
    font-weight: bold;
}

/* PROGRESS */
.progress {
    margin-top: 10px;
    text-align: center;   /* center ONLY this section */
}

.progress small {
    display: block;
}

.bar {
    height: 8px;
    background: #ccc;
    border-radius: 10px;
    margin: 5px auto;   /* centers the bar */
    width: 80%;         /* optional: looks better centered */
}

.fill {
    height: 100%;
    background: #2e8b57;
    border-radius: 10px;
}

.bar {
    height: 8px;
    background: #ccc;
    border-radius: 10px;
    margin-top: 5px;
}

.fill {
    height: 100%;
    background: #2e8b57;
    border-radius: 10px;
}

/* SKILLS */
.section {
    margin-top: 20px;
    text-align: left;
}

.skills span {
    display: inline-block;
    background: #e3f2ea;
    padding: 6px 10px;
    border-radius: 15px;
    margin: 5px 5px 0 0;
    font-size: 13px;
}

/* AMBITION */
.ambition {
    background: #eee;
    padding: 10px;
    border-left: 4px solid green;
    margin-top: 10px;
}

/* LOGOUT */
.logout {
    margin-top: 20px;
    padding: 10px;
    border: 1px solid #aaa;
    border-radius: 10px;
    text-align: center;
    cursor: pointer;
}
</style>

</head>
<body>

<!-- NAVBAR -->
<div class="header">
    <div class="logo"><span>Bhumi</span> volunteer</div>
    <div class="nav">
        <a href="#">Home</a>
        <a href="#">Events</a>
        <a href="#">Newsletter</a>
        <a href="#">Profile</a>
    </div>
</div>

<!-- PROFILE CARD -->
<div class="card">

    <div class="top">
        <div class="avatar">
            <%= initials %>
            <div class="avatar-badge">
                <i class="fas fa-medal"></i>
            </div>
        </div>
    </div>

    <div class="content">
        <h2><%= name %></h2>
        <div class="sub"><%= location %> • <%= email %></div>

        <!-- BADGE -->
        <div class="badge-box">
            <div class="badge-row">
                <div class="badge-left">
                    <div class="badge-icon" style="background:#c0c0c0; width:40px; height:40px; border-radius:50%; display:flex; align-items:center; justify-content:center;">
                        <i class="fas fa-medal"></i>
                    </div>
                    <div>
                        <h3><%= badge %></h3>
                        <small>Earned at 5 events</small>
                    </div>
                </div>
                <div class="events"><%= events %></div>
            </div>

            <div class="progress">
                <small>Progress to Gold</small>
                <div class="bar">
                    <div class="fill" style="width:<%= progress %>%"></div>
                </div>
                <small><%= remaining %> more events to go</small>
            </div>
        </div>

        <!-- SKILLS -->
        <div class="section">
            <b>SKILLS</b><br>
            <div class="skills">
                <span>Solar setup</span>
                <span>Organic farming</span>
                <span>Education</span>
                <span>Waste management</span>
            </div>
        </div>

        <!-- AMBITION -->
        <div class="section">
            <b>MY GREEN AMBITION</b>
            <div class="ambition">
                "My goal is to inspire 1000 people to adopt sustainable habits through eco events."
            </div>
        </div>

        <div class="logout">Log out</div>
    </div>
</div>

</body>
</html>