<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Software Puzzle Project</title>
<link rel="stylesheet" href="css/ss.css">
<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #2980b9, #6dd5fa);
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
    text-align: center;
    padding: 100px 20px;
}

.container h1 {
    font-size: 3.5em;
    color: #fff;
    margin-bottom: 20px;
    text-shadow: 2px 2px 5px rgba(0,0,0,0.5);
}

.container p {
    font-size: 1.3em;
    color: #f0f0f0;
    max-width: 700px;
    margin: 0 auto 40px auto;
}

.btn {
    display: inline-block;
    padding: 15px 30px;
    font-size: 1.1em;
    color: #fff;
    background-color: #27ae60;
    border-radius: 10px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.btn:hover {
    background-color: #2ecc71;
    transform: translateY(-3px);
    box-shadow: 0 5px 15px rgba(0,0,0,0.3);
}

footer {
    text-align: center;
    padding: 20px;
    background-color: rgba(0,0,0,0.6);
    color: #fff;
    position: fixed;
    width: 100%;
    bottom: 0;
}
</style>
</head>
<body>

<header>
    <nav>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="admin.jsp">Admin</a></li>
            <li><a href="user.jsp" style="color:#FFD700;">User</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="contact.jsp">Contact Us</a></li>
        </ul>
    </nav>
</header>

<div class="container">
    <h1>Welcome to Software Puzzle</h1>
    <p>
        Explore a fun and interactive puzzle system designed to enhance problem-solving skills. 
        Users can solve image-based puzzles of varying difficulty and track their progress. 
        Admins can manage puzzle content and users efficiently.
    </p>
    <a href="user.jsp" class="btn">Start Solving</a>
</div>

<footer>
    &copy; 2025 Software Puzzle Project | All Rights Reserved
</footer>

</body>
</html>
