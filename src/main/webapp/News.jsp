<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Eco Nature</title>

<style>
body {
    margin: 0;
    font-family: 'Arial', sans-serif;
    background: #f0fdf4;
}

/* Header Bar */
.top-bar {
    background: #ffffff;
    padding: 15px 40px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
}

.logo {
    font-size: 26px;
    font-weight: bold;
    color: #2e7d32;
    display: flex;
    align-items: center;
}

.logo img {
    width: 35px;
    margin-right: 10px;
}

.nav-menu a {
    margin: 0 15px;
    text-decoration: none;
    font-size: 16px;
    color: #2e7d32;
    font-weight: bold;
}

/* Banner */
.banner {
    height: 350px;
    background: linear-gradient(rgba(0, 150, 100, 0.5),
        rgba(0, 200, 150, 0.5)),
        url('https://images.unsplash.com/photo-1441974231531-c6227db76b6e')
        no-repeat center/cover;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    color: white;
}

.banner h1 {
    font-size: 42px;
    letter-spacing: 1px;
}

/* Cards Section */
.card-container {
    padding: 40px;
    display: flex;
    flex-wrap: wrap;
    gap: 30px;
    justify-content: space-between;
}

.box {
    width: 23%;   /* 4 cards in one line */
    border-radius: 12px;
    overflow: hidden;
    background: white;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
    transition: 0.3s;
}

.box:hover {
    transform: translateY(-10px);
}

.card-title {
    padding: 15px;
    background: linear-gradient(120deg, #6ee7b7, #3b82f6);
    color: white;
    font-size: 20px;
    text-align: center;
    font-weight: bold;
}

.box img {
    width: 100%;
    height: 180px;
    object-fit: cover;
}

.box p {
    padding: 15px;
    font-size: 15px;
    line-height: 1.5;
}

.box h4 {
    margin: 10px 0;
    color: #2e7d32;
    font-size: 17px;
}

/* Read More */
.read-more-content {
    display: none;
}

.read-more-btn {
    color: #1b5e20;
    font-weight: bold;
    cursor: pointer;
    margin-top: 10px;
    display: inline-block;
}
</style>
</head>

<body>

<!-- HEADER -->
<%-- <div class="top-bar">
    <div class="logo">
        <img src="<%=request.getContextPath()%>/img/logo.png"> Eco Nature
    </div>

    <div class="nav-menu">
        <a href="#">Home</a>
        <a href="#">Services</a>
        <a href="#">Projects</a>
        <a href="#">Blog</a>
        <a href="#">Contact</a>
    </div>
</div> --%>

<!-- BANNER -->
<div class="banner">
    <h1>“Our mission: to inspire communities through environment-first event management.”</h1>
</div>

<!-- CARD SECTION -->
<div class="card-container">

    <!-- Card 1 -->
    <div class="box">
        <div class="card-title">Flagship Program</div>
        <img src="<%=request.getContextPath()%>/img/Images_serv.jpg">

        <p>
        <h4>Model Town Development</h4>
        In model towns, careful planning focuses on green spaces...  
        <span id="dots-1">...</span>
        <span id="more-1" class="read-more-content">
            strong infrastructure, and accessible public services. The main goal
            is to improve the quality of life while minimizing the ecological footprint.
        </span>
        <span id="btn-1" class="read-more-btn" onclick="toggleReadMore('1')">Read More</span>
        </p>
    </div>

    <!-- Card 2 -->
    <div class="box">
        <div class="card-title">Foundation for Ecological Security (FES)</div>
        <img src="<%=request.getContextPath()%>/img/eco.school.png">

        <p>
        <h4>Promoting Inclusive Quality Education</h4>
        CHF is dedicated to championing the cause of free education...
        <span id="dots-2">...</span>

        <span id="more-2" class="read-more-content">
            By March 2025, CHF has helped 5,17,336 children learn and grow.
        </span>
        <span id="btn-2" class="read-more-btn" onclick="toggleReadMore('2')">Read More</span>
        </p>
    </div>

    <!-- Card 3 -->
    <div class="box">
        <div class="card-title">WOTR</div>
        <img src="<%=request.getContextPath()%>/img/feild-eco.jpg">

        <p>
            WOTR’s holistic approach rejuvenates rural communities...
            <span id="dots-3">...</span>
            <span id="more-3" class="read-more-content">
                through sustainable farming, water conservation and climate resilience.
            </span>
            <span id="btn-3" class="read-more-btn" onclick="toggleReadMore('3')">Read More</span>
        </p>
    </div>

    <!-- Card 4 -->
    <div class="box">
        <div class="card-title">Support for Senior Citizens</div>
        <img src="<%=request.getContextPath()%>/img/oldAge.img">

        <p>
            India is home to a growing elderly population...
            <span id="dots-4">...</span>

            <span id="more-4" class="read-more-content">
                NGOs provide healthcare, shelter, and emotional support to seniors.
            </span>
            <span id="btn-4" class="read-more-btn" onclick="toggleReadMore('4')">Read More</span>
        </p>
    </div>

    <!-- Card 5 -->
    <div class="box">
        <div class="card-title">Aashritha Charitable Trust</div>
        <img src="<%=request.getContextPath()%>/img/hunger.img">

        <p>
        <h4>NGOs Are Fighting Hunger</h4>
        Millions of people still struggle for daily food despite economic growth.
        </p>
    </div>

    <!-- Card 6 -->
    <div class="box">
        <div class="card-title">Women Power</div>
        <img src="<%=request.getContextPath()%>/img/womenWork.img">

        <p>
        <h4>Skill Training for Women</h4>
        Women learn stitching, computers, driving, and leadership skills.
        </p>
    </div>

    <!-- Card 7 -->
    <div class="box">
        <div class="card-title">Smile Foundation</div>
        <img src="<%=request.getContextPath()%>/img/eco.school.png">

        <p>
        <h4>History of NGOs in India</h4>
        NGOs helped in education, culture, healthcare, and disaster relief since 1800s.
        </p>
    </div>

    <!-- Card 8 -->
    <div class="box">
        <div class="card-title">Ban on Single-Use Plastic</div>
        <img src="<%=request.getContextPath()%>/img/placticPly.img">

        <p>
        <h4>Plastic-Free India Initiatives</h4>
        India is reducing plastic through awareness, alternatives, and sustainability drives.
        </p>
    </div>

</div>

<!-- Script -->
<script>
function toggleReadMore(id) {
    var dots = document.getElementById("dots-" + id);
    var moreText = document.getElementById("more-" + id);
    var btn = document.getElementById("btn-" + id);

    if (dots.style.display === "none") {
        dots.style.display = "inline";
        btn.innerHTML = "Read More";
        moreText.style.display = "none";
    } else {
        dots.style.display = "none";
        btn.innerHTML = "Read Less";
        moreText.style.display = "inline";
    }
}
</script>

</body>
</html>