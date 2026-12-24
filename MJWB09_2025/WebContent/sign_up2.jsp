<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Registration Successful - Software Puzzle</title>
<link rel="stylesheet" href="css/ss.css">
<style>
body {
    margin: 0;
    padding: 0;
    font-family: "Arial", sans-serif;
    background: linear-gradient(135deg, #6dd5fa, #2980b9);
    color: #333;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    text-align: center;
    background-color: rgba(255, 255, 255, 0.95);
    padding: 50px 40px;
    border-radius: 20px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
}

.container h1 {
    color: #27ae60;
    font-size: 2.5em;
    margin-bottom: 20px;
}

.container p {
    font-size: 1.2em;
    margin: 15px 0;
    color: #555;
}

.container a {
    display: inline-block;
    margin-top: 25px;
    padding: 12px 25px;
    font-size: 1.1em;
    color: #fff;
    background-color: #2980b9;
    text-decoration: none;
    border-radius: 10px;
    font-weight: bold;
    transition: 0.3s;
}

.container a:hover {
    background-color: #1f5f8b;
    transform: translateY(-2px);
}

footer {
    position: absolute;
    bottom: 20px;
    width: 100%;
    text-align: center;
    color: #fff;
    font-size: 0.9em;
}
</style>
</head>
<body>
<div class="container">
    <h1> Registration Successful!</h1>
    <p>You have successfully registered for <strong>Software Puzzle</strong>.</p>
    <p>Now you can log in and start solving puzzles!</p>
    <a href="user.jsp">Go to User Login</a>
</div>
<footer>
    &copy; 2025 Software Puzzle Project | All Rights Reserved
</footer>
</body>
</html>
