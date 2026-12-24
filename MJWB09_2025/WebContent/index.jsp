<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>A Software Puzzle</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
body {
    margin: 0;
    padding: 0;
    background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
    font-family: 'Poppins', sans-serif;
    color: #fff;
    overflow-x: hidden;
}

h2 {
    margin-top: 40px;
    font-size: 36px;
    letter-spacing: 2px;
    text-shadow: 0px 0px 15px #00bcd4;
}

.navbar {
    display: flex;
    justify-content: center;
    align-items: center;
    background: rgba(255,255,255,0.05);
    backdrop-filter: blur(10px);
    padding: 15px 0;
    border-bottom: 1px solid rgba(255,255,255,0.1);
}

.navbar ul {
    list-style: none;
    padding: 0;
    display: flex;
    gap: 100px;
}

.navbar ul li a {
    text-decoration: none;
    color: #00e5ff;
    font-weight: 600;
    transition: 0.3s;
}

.navbar ul li a:hover {
    color: #fff;
    text-shadow: 0px 0px 10px #00e5ff;
}

.modules {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 40px;
    justify-content: center;
    padding: 60px;
    max-width: 1100px;
    margin: auto;
}

.module-card {
    background: rgba(255,255,255,0.1);
    border-radius: 20px;
    padding: 30px;
    text-align: center;
    box-shadow: 0 0 10px rgba(0,0,0,0.4);
    transition: transform 0.3s, box-shadow 0.3s;
}

.module-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 0 25px rgba(0, 255, 255, 0.3);
}

.module-card h3 {
    font-size: 22px;
    color: #00e5ff;
    margin-bottom: 15px;
}

.module-card p {
    font-size: 14px;
    color: #ddd;
    line-height: 1.6;
}

footer {
    text-align: center;
    padding: 20px;
    background: rgba(255,255,255,0.05);
    border-top: 1px solid rgba(255,255,255,0.1);
    color: #aaa;
    font-size: 13px;
}
</style>
</head>
<body>

    <center><h2>A Software Puzzle</h2></center>

    <div class="navbar">
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="admin.jsp">Admin</a></li>
            <li><a href="user.jsp">User</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="contact.jsp">Contact</a></li>
        </ul>
    </div>

    <section class="modules">
        <div class="module-card">
            <h3>Admin Module</h3>
            <p>Manage puzzle levels, monitor user progress, and control difficulty configurations for each puzzle session.</p>
        </div>
        <div class="module-card">
            <h3>User Module</h3>
            <p>Users can register, login, and attempt puzzles. Progress and scores are tracked dynamically.</p>
        </div>
        <div class="module-card">
            <h3>Puzzle Generator</h3>
            <p>Dynamically generates unique puzzles using software code logic and randomization algorithms.</p>
        </div>
        <div class="module-card">
            <h3>Leaderboard</h3>
            <p>Displays top scorers, time-based rankings, and challenge completion rates across all users.</p>
        </div>
        <div class="module-card">
            <h3>About System</h3>
            <p>Learn how the Software Puzzle enhances security by converting computational problems into puzzle challenges.</p>
        </div>
        <div class="module-card">
            <h3>Contact & Support</h3>
            <p>Get in touch with the developers, submit feedback, or report technical issues for assistance.</p>
        </div>
    </section>

    <footer>
        2025 Software Puzzle | Designed for Secure Computing Simulation
    </footer>

</body>
</html>
