<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Login | Software Puzzle</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
/* General Body */
body {
    margin: 0;
    padding: 0;
    font-family: 'Poppins', sans-serif;
    background: radial-gradient(circle at top left, #0f2027, #203a43, #2c5364);
    color: #fff;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Container for login */
.login-container {
    background: rgba(255,255,255,0.05);
    padding: 50px 40px;
    border-radius: 20px;
    box-shadow: 0 0 25px rgba(0, 255, 255, 0.2);
    backdrop-filter: blur(10px);
    text-align: center;
    width: 380px;
    position: relative;
    animation: floatBox 3s ease-in-out infinite;
}

/* Floating animation */
@keyframes floatBox {
    0% { transform: translateY(0px); }
    50% { transform: translateY(-10px); }
    100% { transform: translateY(0px); }
}

/* Header */
.login-container h2 {
    font-size: 30px;
    color: #00e5ff;
    text-shadow: 0 0 15px #00bcd4;
    margin-bottom: 30px;
}

/* Labels and Inputs */
.login-container label {
    display: block;
    text-align: left;
    font-weight: 600;
    margin: 10px 0 5px;
}

.login-container input[type="text"],
.login-container input[type="password"] {
    width: 100%;
    padding: 12px;
    border-radius: 8px;
    border: none;
    outline: none;
    font-size: 14px;
    color: #fff;
    background: rgba(255,255,255,0.1);
    box-shadow: inset 0 0 5px rgba(0,255,255,0.2);
    margin-bottom: 15px;
    transition: 0.3s;
}

.login-container input[type="text"]:focus,
.login-container input[type="password"]:focus {
    box-shadow: 0 0 10px #00e5ff;
}

/* Buttons */
.login-buttons {
    display: flex;
    justify-content: space-between;
    margin-top: 15px;
}

.login-buttons input[type="submit"],
.login-buttons input[type="reset"] {
    width: 48%;
    padding: 12px;
    border: none;
    border-radius: 8px;
    font-weight: bold;
    cursor: pointer;
    color: #fff;
    background: linear-gradient(90deg, #00bcd4, #007bff);
    box-shadow: 0 0 10px rgba(0, 255, 255, 0.3);
    transition: 0.3s;
}

.login-buttons input[type="submit"]:hover,
.login-buttons input[type="reset"]:hover {
    background: linear-gradient(90deg, #007bff, #00bcd4);
    transform: scale(1.05);
    box-shadow: 0 0 20px rgba(0, 255, 255, 0.4);
}

/* New User Link */
.new-user {
    margin-top: 20px;
    display: block;
    color: #00e5ff;
    text-decoration: none;
    font-weight: 600;
    transition: 0.3s;
}

.new-user:hover {
    text-shadow: 0 0 10px #00e5ff;
}

/* Navigation Modules */
.nav-links {
    text-align: center;
    margin-bottom: 20px;
}

.nav-links a {
    text-decoration: none;
    color: #00e5ff;
    font-weight: 600;
    margin: 0 15px;
    transition: 0.3s;
}

.nav-links a:hover {
    text-shadow: 0 0 10px #00e5ff;
}
</style>

<script type="text/javascript">
function valid() {
    var email = document.s.email.value.trim();
    if(email == "") {
        alert("Enter Email Id");
        document.s.email.focus();
        return false;
    }
    var pass = document.s.pass.value.trim();
    if(pass == "") {
        alert("Enter Password");
        document.s.pass.focus();
        return false;
    }
    return true;
}
</script>
</head>

<body>

<div class="login-container">

    <!-- Navigation Modules -->
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="admin.jsp">Admin</a>
        <a href="user.jsp">User</a>
    </div>

    <h2>User Login</h2>
    <form name="s" action="user1.jsp" method="post" onsubmit="return valid()">
        <label>Email Address</label>
        <input type="text" name="email" placeholder="Enter your email">

        <label>Password</label>
        <input type="password" name="pass" placeholder="Enter your password">

        <!-- Submit + Reset in one line -->
        <div class="login-buttons">
            <input type="submit" value="Login">
            <input type="reset" value="Reset">
        </div>
    </form>

    <a href="userreg.jsp" class="new-user">New User? Register here</a>

</div>

</body>
</html>
