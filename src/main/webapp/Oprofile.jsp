<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Organization Profile</title>

<style>
    body { font-family: Arial, sans-serif; margin: 0; background: #f0f4ff; }
    .header { background: #1746A2; padding: 20px; color: white; font-size: 22px; font-weight: bold; }
    .container { width: 90%; margin: 20px auto; }
    .profile-box { background: white; padding: 25px; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); margin-bottom: 30px; display: flex; gap: 30px; align-items: center; }
    .profile-icon { width: 110px; height: 110px; background: #1746A2; color: white; border-radius: 50%; display: flex; justify-content: center; align-items: center; font-size: 40px; font-weight: bold; }
    .details { font-size: 15px; color: #333; width: 100%; }
    .details p { margin: 6px 0; }
    .details strong { color: #1746A2; }
    .details input, .details textarea { width: 100%; padding: 8px; margin-top: 4px; margin-bottom: 12px; border-radius: 5px; border: 1px solid #ccc; }
    .details button { background: #27ae60; color: #fff; padding: 12px 20px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; }
    .details button:hover { background: #1e8449; }
</style>

</head>
<body>

<div class="header">Organization Profile</div>

<div class="container">

    <div class="profile-box">
        <div class="profile-icon">O</div>
        <div class="details">
            <form action="OrgProfile" method="post">
                <p>
                    <strong>Organization Name:</strong><br>
                    <input type="text" name="orgName" required>
                </p>
                <p>
                    <strong>Email:</strong><br>
                    <input type="email" name="orgEmail" required>
                </p>
                <p>
                    <strong>Contact Number:</strong><br>
                    <input type="text" name="orgContact" maxlength="10" required>
                </p>
                <p>
                    <strong>City:</strong><br>
                    <input type="text" name="city" required>
                </p>
                <p>
                    <strong>State:</strong><br>
                    <input type="text" name="state" required>
                </p>
                <p>
                    <strong>Description:</strong><br>
                    <textarea name="description" rows="4" required></textarea>
                </p>
                <p>
                    <strong>Website:</strong><br>
                    <input type="url" name="link" >
                </p>
                <button type="submit">Save Profile</button>
            </form>
        </div>
    </div>

</div>

</body>
</html>
