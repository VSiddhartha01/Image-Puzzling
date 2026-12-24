<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Contact Us - Software Puzzle</title>
<link rel="stylesheet" href="css/ss.css">
<style>
body {
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #2980b9, #6dd5fa);
    color: #333;
}

header {
    background-color: rgba(0,0,0,0.6);
    padding: 15px 0;
    box-shadow: 0 4px 8px rgba(0,0,0,0.2);
}

nav ul {
    display: flex;
    justify-content: center;
    list-style-type: none;
    padding: 0;
    margin: 0;
}

nav ul li {
    margin: 0 30px;
}

nav ul li a {
    text-decoration: none;
    color: #fff;
    font-weight: bold;
    font-size: 1.1em;
    transition: 0.3s;
}

nav ul li a:hover {
    color: #ffd700;
}

.container {
    max-width: 700px;
    margin: 80px auto;
    background-color: rgba(255,255,255,0.95);
    padding: 40px 30px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
    text-align: center;
}

.container h1 {
    color: #2980b9;
    margin-bottom: 30px;
}

.container p {
    font-size: 1.2em;
    margin: 10px 0;
}

.container a {
    display: inline-block;
    margin-top: 20px;
    padding: 12px 25px;
    background-color: #27ae60;
    color: #fff;
    font-weight: bold;
    border-radius: 8px;
    text-decoration: none;
    transition: 0.3s;
}

.container a:hover {
    background-color: #2ecc71;
    transform: translateY(-2px);
}

footer {
    text-align: center;
    padding: 15px;
    background-color: rgba(0,0,0,0.6);
    color: #fff;
    margin-top: 50px;
}
</style>
</head>
<body>

<header>
    <nav>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="admin.jsp">Admin</a></li>
            <li><a href="user.jsp">User</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="contact.jsp" style="color:#FFD700;">Contact Us</a></li>
        </ul>
    </nav>
</header>

<div class="container">
    <h1>Contact Us</h1>
    <p><strong>Phone:</strong> 9581022022</p>
    <p><strong>Name:</strong> Ram Innovative</p>
    <p><strong>Address:</strong> Somajiguda, Beside Yashoda Hospital, Hyderabad</p>
    <a href="index.jsp">Back to Home</a>
</div>

<footer>
    &copy; 2025 Software Puzzle Project | All Rights Reserved
</footer>

</body>
</html>
