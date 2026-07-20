<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Volunteer Profile Form</title>

<style>
h1 {
	text-align: center;
	color: darkblue
}

body {
	font-family: Arial, sans-serif;
	background: #f5f7f2;
	margin: 0;
	padding: 0;
}

.container {
	width: 80%;
	margin: auto;
	padding: 20px 0;
}

.section {
	background: white;
	padding: 20px;
	margin-bottom: 25px;
	border-radius: 12px;
	box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
}

.section-title {
	font-size: 20px;
	margin-bottom: 15px;
	color: #2c5e2c;
	font-weight: bold;
}

.c1, textarea, select {
	width: 100%;
	padding: 10px;
	margin: 8px 0;
	border-radius: 8px;
	border: 1px solid #ccc;
	font-size: 15px;
}
/* .check{
        widt:50%;
        margin:0px;
        } */
.submit-btn {
	padding: 12px 20px;
	background: #6bbb6b;
	color: white;
	font-size: 18px;
	border: none;
	border-radius: 10px;
	cursor: pointer;
}

.submit-btn:hover {
	background: #5aaa5a;
}
</style>
</head>
<body>

	<h1>Update Your Profile</h1>
	<div class="container">

		<form action="VolunteerServlet" method="post"
			enctype="multipart/form-data">

			<!-- PROFILE INTRO -->
			<div class="section">
				<div class="section-title">Profile Intro</div>

				<label>Profile Photo</label> <input type="file" name="profilePhoto"
					class="c1"> <label>Full Name</label> <input type="text"
					name="name" placeholder="Enter Your name" class="c1">

				<input type="hidden" name="badges"
					placeholder="e.g., Eco Volunteer, Climate Supporter" class="c1">
				<label for="check">Gender : </label> <input type="radio"
					name="gender" value="male" class="check"> Male <input type="radio"
					name="gender"  value="female" class="check"> Female <br> <label
					for="check">Date of Birth</label> <input type="text"
					class="datepicker">
			</div>


			<!-- MY GREEN STORY -->
			<div class="section">
				<div class="section-title">My Green Story</div>

				<textarea name="story" rows="6"
					placeholder="Write the volunteer’s eco journey here..."></textarea>
			</div>




			<!-- SUBMIT -->
			<div class="section">
				<button class="submit-btn" type="submit">Submit Profile</button>
			</div>

		</form>

	</div>

</body>
</html>
