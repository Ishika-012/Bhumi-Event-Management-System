<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%
   HttpSession s = request.getSession(false);
 if (s != null && s.getAttribute("email") != null) {
    response.sendRedirect("home.jsp");
    return;
}
 response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Log In Page</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
	<div class="login">
		<!-- Volunteer and Organizer tabs -->
		<div class="container">
			<button type="button" class="tab tab1" id="vol" name="Volunteer">Volunteer</button>
			<button type="button" class="tab" id="org" name="Organizer">Organizer</button>
		</div>
		<form action="LoginServlet" method="post">
			<input type="hidden" name="type" id="typeInput" value="Volunteer">

			<h1>Log In</h1>
			<div>
				<label for="name" class="lab">Email ID</label> <input type="text"
					name="email" id="name" required>
			</div>


			<div>
				<label for="passw" class="lab">Password</label> <input
					type="password" id="passw" name="pass" required>
			</div>
			<br> <input type="submit" id="submit">


			<p>
				Don't have an account? <a href="Signin.jsp">Sign In</a>
			</p>
		</form>
	</div>

	<div id="img">
		<img src="<%=request.getContextPath() + "/Logo.png"%>" alt="logo"
			width="70%">
	</div>

	<script>

const inputs = document.querySelectorAll('input');
const tabs = document.querySelectorAll(".tab");

 inputs.forEach(input => {
  input.addEventListener('click', () => {
    const label = input.previousElementSibling;

    input.style.boxShadow= "1px 1px 10px green";
    label.style.top = '-1.5rem';
    label.style.left="-0.5rem";
    label.style.fontSize="11pt";
    label.style.transition = '0.2s ease-in';
    label.style.color = 'black';
  });

  input.addEventListener('blur', () => {
  const label = input.previousElementSibling;
    if(input.value === '') {
       input.style.boxShadow= "none";
      label.style.top = '0.1rem';
      label.style.left="0rem";
      label.style.fontSize="12pt";
      label.style.fontSize = '1rem';
      label.style.color = 'gray';
    }
  });
});

tabs.forEach(tab => {
  tab.addEventListener('click', () => {

    tabs.forEach(t => t.classList.remove('active'));

    tab.classList.add('active');

    //sending type of user
    const type = tab.name;

    document.getElementById("typeInput").value = type;

  });
});

</script>

</body>
</html>