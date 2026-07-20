<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   <%
    if ("true".equals(request.getParameter("logout"))) {
        HttpSession ss = request.getSession(false);
        if (ss != null) {
            ss.invalidate();
        }
        response.sendRedirect("index.jsp");
        return;
    }

    // Determine user type from session (set at login from DB)
    HttpSession sessType = request.getSession(false);
    String userType = (sessType != null) ? (String) sessType.getAttribute("type") : null;
    boolean isOrganizer = "Organizer".equalsIgnoreCase(userType);
%>
   
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bhumi - Eco-Friendly Initiative Tracker</title>
    
    <!-- Font Awesome for simple icons --><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    
    <style>
        /* --- 1. Base Styles & Variables --- */
        :root {
            --green: #2e8b57;       /* Primary Eco Green */
            --light-green: #eaf8e9; /* Soft background */
            --brown: #8B4513;       /* Organizer accent */
            --white: #fff;
            --shadow: 0 4px 10px rgba(0, 0, 0, 0.1); /* Lighter shadow */
            --border-radius: 8px;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', sans-serif;
            color: #333;
            background-color: var(--light-green);
            line-height: 1.6;
        }

        a { text-decoration: none; color: var(--green); }
        ul { list-style: none; }

        /* --- 2. Header and Navigation (Clean Split Layout) --- */
        .header {
            background: var(--white);
            padding: 15px 30px;
            display: flex;
            justify-content: space-between; /* Logo/Nav left, Actions right */
            align-items: center;
            box-shadow: var(--shadow);
            flex-wrap: wrap; 
        }

        /* Group Left Side (Logo + Navigation) */
        .header-left {
            display: flex;
            align-items: center;
        }
        
        /* NEW WRAPPER for vertical stacking of Logo and Nav */
        .logo-and-nav-wrapper {
            display: flex;
            flex-direction: column; /* Stack vertically: Logo on top, Nav below */
            align-items: flex-start; /* Align content to the left */
            gap: 5px; /* Small space between logo and navigation */
        }
        
        /* Logo (Simple Icon + Text) */
        .logo-container {
            display: flex;
            align-items: center;
        }

        /* Simplified Logo representation */
        .logo-icon {
            font-size: 2em;
            color: var(--green);
            margin-right: 8px;
        }
        
        .logo-text {
            font-size: 1.8em;
            font-weight: bold;
            color: var(--green);
        }

        /* Navigation Menu (Row of icons below logo) */
        .navbar {
            margin: 0;
        }

        .nav-list {
            display: flex; /* Keeps the links themselves in a horizontal row */
            gap: 20px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            padding: 8px 12px;
            color: #555;
            border-radius: 6px;
            transition: background-color 0.2s, color 0.2s;
            font-weight: 500;
        }

        .nav-link i { margin-right: 6px; }

        .nav-link:hover {
            color: var(--white);
            background-color: var(--green);
        }
        
        /* Group Right Side (Search + About Us + Toggle) */
        .header-actions {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .search-bar {
            display: flex;
            border: 1px solid #ddd;
            border-radius: 20px;
            overflow: hidden;
        }

        .search-bar input {
            padding: 7px 10px;
            border: none;
            width: 140px; 
            outline: none;
        }

        .search-bar button {
            background-color: var(--green);
            color: var(--white);
            border: none;
            padding: 7px 10px;
            cursor: pointer;
        }

        .about-us-btn {
            padding: 8px 15px;
            background-color: var(--green);
            color: var(--white);
            border-radius: 20px;
            font-size: 0.9em;
            transition: background-color 0.2s;
        }
        .about-us-btn:hover { background-color: #4CAF50; }
        
        /* --- 3. Role Switcher (Pure CSS) --- */
        #role-toggle { display: none; }
        .main-content { max-width: 1100px; margin: 25px auto; padding: 0 20px; }
        
        /* Moved role selector into header-actions */
        .role-switch-label {
            display: inline-flex;
            cursor: pointer;
            background: #ddd;
            border-radius: 25px;
            padding: 4px;
            position: relative;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        
        .role-switch-label::before {
            content: '';
            position: absolute;
            width: 50%;
            height: 85%;
            top: 50%;
            left: 4px;
            transform: translateY(-50%);
            background: var(--green);
            border-radius: 20px;
            transition: all 0.3s;
            z-index: 1;
        }
        
        /* Organizer Mode Styles */
        #role-toggle:checked ~ .header .volunteer-nav,
        #role-toggle:checked ~ .main-content .volunteer-content { display: none; }

        #role-toggle:checked ~ .header .organizer-nav,
        #role-toggle:checked ~ .main-content .organizer-content { display: flex; flex-direction: column; }
        
        #role-toggle:checked + .role-switch-label::before {
            transform: translateY(-50%) translateX(97%);
            background: var(--brown);
        }
        
        .role-switch-label span {
            padding: 6px 15px;
            font-weight: bold;
            color: #333;
            transition: color 0.3s;
            z-index: 2;
            white-space: nowrap;
        }
        
        .role-switch-label span:first-child { color: var(--white); }
        #role-toggle:checked + .role-switch-label span:first-child { color: #333; }
        #role-toggle:checked + .role-switch-label span:last-child { color: var(--white); }

        /* Disabled toggle styling — visible but not interactive */
        .role-switch-label.disabled {
            cursor: not-allowed;
            opacity: 0.6;
        }

        /* Organizer Navigation Color */
        .organizer-nav { display: none; }
        .organizer-nav .nav-link:hover { background-color: var(--brown); }
        .organizer-nav .nav-link { color: #888; } /* Lighter text for organizer links */


        /* --- 4. Content Sections --- */
        .content-section {
            background: var(--white);
            padding: 30px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            margin-bottom: 20px;
        }
        
        .content-section h2 {
            color: var(--green);
            margin-bottom: 20px;
            text-align: center;
            font-size: 2.2em; /* Slightly larger title */
        }
        .content-section p {
            text-align: center;
            margin-bottom: 25px;
            color: #555;
            font-size: 1.1em;
        }

        /* Image Grid for visual appeal */
        .image-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 25px; /* Increased gap for better separation */
            margin-top: 20px;
            justify-content: center;
        }

        .event-image-card {
            width: 100%;
            max-width: 320px; /* Slightly wider cards */
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.2s ease-in-out;
            background-color: var(--white);
        }

        .event-image-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        .event-image-card img {
            width: 100%;
            height: 220px;
            object-fit: cover;
            border-bottom: 4px solid var(--green); /* Thicker bottom border */
        }
        
        .image-card-content {
            padding: 15px;
            text-align: left;
        }
        .image-card-content h3 {
            font-size: 1.4em;
            color: var(--green);
            margin-bottom: 8px;
        }
        .image-card-content p {
            font-size: 1em;
            color: #666;
            line-height: 1.4;
            text-align: left;
        }

        /* Volunteer Specific Content */
        .volunteer-feature-card {
            margin-top: 50px;
            background-color: #d4edda;
            border: 2px solid var(--green);
            border-radius: var(--border-radius);
            padding: 30px;
            text-align: center;
            box-shadow: var(--shadow);
        }
        .volunteer-feature-card h3 {
            color: var(--green);
            font-size: 2em;
            margin-bottom: 10px;
        }
        .volunteer-feature-card .cta-button {
            display: inline-block;
            padding: 12px 30px;
            background-color: var(--green);
            color: var(--white);
            border-radius: 25px;
            font-weight: bold;
            transition: background-color 0.3s;
        }
        .volunteer-feature-card .cta-button:hover { background-color: #4CAF50; }

        /* Organizer Content Specifics */
        .organizer-content h2 { color: var(--brown); }
        .organizer-content .image-grid .event-image-card img { border-bottom-color: var(--brown); }
        .organizer-content .image-card-content h3 { color: var(--brown); }
        .organizer-content .volunteer-feature-card { border-color: var(--brown); background-color: #fff8e8; }
        .organizer-content .volunteer-feature-card h3 { color: var(--brown); }
        .organizer-content .volunteer-feature-card .cta-button { background-color: var(--brown); }
        .organizer-content .volunteer-feature-card .cta-button:hover { background-color: #a06e33; }
        
        /* Hide Organizer Content by default */
        .organizer-content { display: none; }

        /* --- 5. Footer --- */
        .footer {
            text-align: center;
            padding: 15px;
            background-color: var(--green);
            color: var(--white);
            font-size: 0.85em;
            margin-top: 30px;
        }
        .profile-icon {
    width: 40px;
    height: 40px;
    background: #2b7a4b;
    color: white;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    font-weight: bold;
    cursor: pointer;
    user-select: none;
}

.profile-container {
    position: relative;
    display: inline-block;
}

.dropdown {
    position: absolute;
    top: 50px;
    right: 0;
    background: white;
    width: 150px;
    border-radius: 8px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    display: none;      /* IMPORTANT */
    flex-direction: column;
    z-index: 999;
}

.dropdown a {
    padding: 10px;
    text-decoration: none;
    color: #333;
    border-bottom: 1px solid #eee;
    display: block;
}

.dropdown a:hover {
    background: #f5fff7;
}
        
        
        /* Responsive Adjustments */
        @media (max-width: 900px) {
             /* When screen is narrower, adjust header-left to ensure stack is clean */
             .header { justify-content: space-around; gap: 15px; }
             .logo-and-nav-wrapper { align-items: center; } /* Center stack on smaller screens */
             .header-actions { order: 3; flex-basis: 100%; justify-content: center; margin-top: 10px; }
             .search-bar input { width: 100px; }
        }
        @media (max-width: 500px) {
            .logo-container { flex-basis: 100%; justify-content: center; margin-bottom: 10px; }
            .nav-link span { display: none; } /* Icon only on small screens */
            .nav-link { padding: 8px; }
            .image-grid { flex-direction: column; align-items: center; }
            .event-image-card { max-width: 90%; }
            .header-actions { flex-wrap: wrap; justify-content: center; }
            .search-bar { width: 100%; margin-bottom: 10px; }
            .about-us-btn { flex-basis: 100%; }
        }
    </style>
</head>
<body>

    <!-- PURE CSS ROLE TOGGLE CHECKBOX -->
    <input type="checkbox" id="role-toggle" <%= isOrganizer ? "checked" : "" %> disabled>

    <!-- Header and Navigation Section --><header class="header">
        
        <!-- LEFT SIDE: Logo and Navigation (Now stacked vertically) --><div class="header-left">
            <div class="logo-and-nav-wrapper">
                
                <!-- 1. Logo (Upper Left) --><div class="logo-container">
                   <img src="<%=request.getContextPath() + "/Logo.png"%>" alt="logo"width="10%">
                    <h1 class="logo-text">Bhumi</h1>
                </div>

                <!-- 2. Navigation Menu (Volunteer) --><nav class="navbar volunteer-nav">
                    <ul class="nav-list">
                        <li><a href="#" class="nav-link"><i class="fas fa-home"></i> <span>Home</span></a></li>
                        <li><a href="VEvent.jsp" class="nav-link"><i class="fas fa-calendar-alt"></i> <span>Events</span></a></li>
                        <li><a href="News.jsp" class="nav-link"><i class="fas fa-newspaper"></i> <span>Newsletter</span></a></li>
                        <li><a href="Vprofile.jsp" class="nav-link"><i class="fas fa-leaf"></i> <span>Profile</span></a></li>
                    </ul>
                </nav>

                <!-- 2. Navigation Menu (Organizer) --><nav class="navbar organizer-nav">
                    <ul class="nav-list">
                        <li><a href="Dashboard.jsp" class="nav-link"><i class="fas fa-chart-line"></i> <span>Dashboard</span></a></li>
                        <li><a href="News.jsp" class="nav-link"><i class="fas fa-users"></i> <span>Newsletter</span></a></li>
                        <li><a href="Oprofile.jsp" class="nav-link"><i class="fas fa-file-alt"></i> <span>Profile</span></a></li>
                    </ul>
                </nav>
            </div>
        </div>

        <!-- RIGHT SIDE: Actions and Toggle Switch --><div class="header-actions">
            
            <!-- Search Bar --><div class="search-bar">
                <input type="text" placeholder="Search...">
                <button type="submit"><i class="fas fa-search"></i></button>
            </div>
            
           <!-- <a href="#" class="about-us-btn">Login</a> -->
           <%
    HttpSession s = request.getSession(false);
    String userName = null;
    if (s != null) {
        userName = (String) s.getAttribute("fname");
    }
%>

<% if (userName == null) { %>

    <a href="index.jsp" class="login-btn">Login</a>

<% } else { 
    String first = userName.substring(0,1).toUpperCase();
%>

    <div class="profile-container">
        <div class="profile-icon" onclick="toggleMenu()"><%= first %></div>

        <div id="menu" class="dropdown">
           <a href="home.jsp?logout=true">Logout</a>
        </div>
    </div>

<% } %>
             
            
            <!-- Role Toggle Switch (visible, but disabled so it reflects DB type only) -->
            <label for="role-toggle" class="role-switch-label disabled">
                <span>Volunteer</span>
                <span>Organizer</span>
            </label>
        </div>
    </header>

    <!-- Main Content Section --><main class="main-content">
        
        <!-- VOLUNTEER HOME PAGE CONTENT (Default) --><div class="volunteer-content">
            <section class="content-section">
                <h2>Explore Inspiring Eco-Friendly Initiatives</h2>
                <p>Discover local events, connect with nature, and make a real impact on our planet.</p>
                
                <!-- Event Image Highlights --><div class="image-grid">
                    <div class="event-image-card">
                        <!-- Placeholder text focuses on the visual theme -->
                        <img src="https://placehold.co/400x250/2e8b57/ffffff?text=GREEN+GUARDIANS" alt="Tree Planting Event">
                        <div class="image-card-content">
                            <h3>Green Guardians Initiative</h3>
                            <p>Join our largest environmental drive to date! **Plant native species**, track growth digitally, and revive local ecosystems for a healthier planet.</p>
                        </div>
                    </div>
                    <div class="event-image-card">
                        <!-- Placeholder text focuses on the visual theme -->
                        <img src="https://placehold.co/400x250/4CAF50/ffffff?text=SUSTAINABLE+LIVING" alt="Recycling Workshop">
                        <div class="image-card-content">
                            <h3>Sustainable Living Academy</h3>
                            <p>**Master the art of minimizing your footprint.** Expert-led workshops on advanced home composting, reusable material swaps, and mindful consumption.</p>
                        </div>
                    </div>
                    <div class="event-image-card">
                        <!-- Placeholder text focuses on the visual theme -->
                        <img src="https://placehold.co/400x250/008000/ffffff?text=OCEAN+HEROES" alt="Coastal Cleanup">
                        <div class="image-card-content">
                            <h3>Ocean Heroes Campaign</h3>
                            <p>**Dedicate a morning to protecting marine life.** Help clear plastic and debris from vulnerable coastal zones, ensuring a safe habitat for sea creatures.</p>
                        </div>
                    </div>
                </div>
                
                <!-- Bonus Points Section --><div class="volunteer-feature-card">
                    <h3>Earn Points, Unlock Rewards!</h3>
                    <p>Every action you take, every event you join, helps you earn valuable Bhumi Points. Redeem them for exclusive eco-friendly merchandise, discounts, and more!</p>
                    <a href="#" class="cta-button">See Your Rewards</a>
                </div>
            </section>
        </div>

        <!-- ORGANIZER HOME PAGE CONTENT (Toggled) --><div class="organizer-content">
            <section class="content-section">
                <h2>Manage Your Eco-Initiatives</h2>
                <p>Plan, organize, and track your environmental campaigns with ease.</p>

                <!-- Organizer Management Highlights --><div class="image-grid">
                    <div class="event-image-card" style="border-bottom-color: var(--brown);">
                        <!-- Placeholder text focuses on the visual theme -->
                        <img src="https://placehold.co/400x250/A0522D/ffffff?text=EVENT+LAUNCHPAD" alt="Event Planning">
                        <div class="image-card-content">
                            <h3 style="color: var(--brown);">Easy Event Launchpad</h3>
                            <p>**From concept to completion in minutes.** Use our intuitive templates and planning tools to set goals, define tasks, and instantly recruit volunteers.</p>
                        </div>
                    </div>
                    <div class="event-image-card" style="border-bottom-color: var(--brown);">
                        <!-- Placeholder text focuses on the visual theme -->
                        <img src="https://placehold.co/400x250/8B4513/ffffff?text=COORDINATE+TEAMS" alt="Volunteer Coordination">
                        <div class="image-card-content">
                            <h3 style="color: var(--brown);">Connect & Coordinate</h3>
                            <p>**Access a real-time volunteer dashboard.** Manage sign-ups, send targeted announcements, and ensure every team member is utilized effectively for maximum impact.</p>
                        </div>
                    </div>
                    <div class="event-image-card" style="border-bottom-color: var(--brown);">
                        <!-- Placeholder text focuses on the visual theme -->
                        <img src="https://placehold.co/400x250/CD853F/ffffff?text=VISUALIZE+IMPACT" alt="Impact Tracking">
                        <div class="image-card-content">
                            <h3 style="color: var(--brown);">Visualize Your Success</h3>
                            <p>**Automatically measure the success of your campaigns.** Generate visual reports on carbon offset, debris collected, and community engagement for clear public communication.</p>
                        </div>
                    </div>
                </div>
                
                <!-- Organizer Call to Action --><div class="volunteer-feature-card" style="background-color: #fff8e8; border-color: var(--brown);">
                    <h3 style="color: var(--brown);">Empower Your Green Vision</h3>
                    <p style="color: #666;">Bhumi provides the platform to turn your environmental ideas into successful, community-driven projects. Start making a bigger difference today!</p>
                    <a href="#" class="cta-button" style="background-color: var(--brown);">Launch New Initiative</a>
                </div>
            </section>
        </div>
    </main>

    <!-- Footer Section --><footer class="footer">
        <p>&copy; 2025 Bhumi. | हर पल, धरती के साथ.</p>
    </footer>
<script>
function toggleMenu() {
    let m = document.getElementById("menu");
    if (!m) return;
    m.style.display = m.style.display === "flex" ? "none" : "flex";
}

document.addEventListener("click", function(e) {
    let menu = document.getElementById("menu");
    if (!menu) return;

    if (!e.target.closest(".profile-icon")) {
        menu.style.display = "none";
    }
});
</script>

</body>
</html>