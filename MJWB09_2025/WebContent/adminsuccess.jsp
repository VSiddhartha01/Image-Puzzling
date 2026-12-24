<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard | Software Puzzle</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Poppins', sans-serif;
    background: radial-gradient(circle at top left, #0f2027, #203a43, #2c5364);
    color: #fff;
    min-height: 100vh;
    overflow-x: hidden;
}

/* Header Section */
header {
    background: rgba(255,255,255,0.05);
    backdrop-filter: blur(10px);
    padding: 25px 0;
    text-align: center;
    border-bottom: 1px solid rgba(255,255,255,0.1);
    box-shadow: 0 0 10px rgba(0,0,0,0.5);
}

header h2 {
    font-size: 32px;
    letter-spacing: 1.5px;
    color: #00e5ff;
    text-shadow: 0 0 20px #00bcd4;
    margin: 0;
}

/* Dashboard Container */
.dashboard {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 40px;
    justify-content: center;
    padding: 60px 100px;
}

/* Card Styles */
.card {
    background: rgba(255,255,255,0.08);
    border-radius: 20px;
    padding: 40px 20px;
    text-align: center;
    box-shadow: 0 0 20px rgba(0,255,255,0.1);
    transition: 0.3s ease-in-out;
    backdrop-filter: blur(6px);
    position: relative;
    overflow: hidden;
}

.card:hover {
    transform: translateY(-8px);
    box-shadow: 0 0 25px rgba(0,255,255,0.3);
}

/* Button Style */
.btn {
    display: inline-block;
    background: linear-gradient(90deg, #00bcd4, #007bff);
    color: white;
    border: none;
    padding: 12px 30px;
    border-radius: 10px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.4s;
    text-decoration: none;
    box-shadow: 0 0 10px rgba(0,255,255,0.2);
}

.btn:hover {
    background: linear-gradient(90deg, #007bff, #00bcd4);
    box-shadow: 0 0 25px rgba(0,255,255,0.5);
    transform: scale(1.05);
}

/* Logout Button */
.logout {
    text-align: center;
    margin-top: 30px;
}

.logout a {
    text-decoration: none;
    background: linear-gradient(90deg, #00bcd4, #007bff);
    color: white;
    font-weight: 600;
    padding: 12px 30px;
    border-radius: 8px;
    transition: 0.3s;
    box-shadow: 0 0 15px rgba(0,255,255,0.3);
}

.logout a:hover {
    background: linear-gradient(90deg, #007bff, #00bcd4);
    box-shadow: 0 0 25px rgba(0,255,255,0.5);
}

/* Footer */
footer {
    text-align: center;
    padding: 15px;
    font-size: 14px;
    color: #bbb;
    background: rgba(255,255,255,0.05);
    border-top: 1px solid rgba(255,255,255,0.1);
}
</style>
</head>

<body>

<header>
    <h2>Software Puzzle Admin Dashboard</h2>
</header>

<div class="dashboard">
    <div class="card">
        <form action="fileupload.jsp">
            <button type="submit" class="btn">Upload Files</button>
        </form>
    </div>

    <div class="card">
        <form action="puzzlereq.jsp">
            <button type="submit" class="btn"> Puzzle Requests</button>
        </form>
    </div>

    <div class="card">
        <form action="userreq.jsp">
            <button type="submit" class="btn"> User Requests</button>
        </form>
    </div>

    <div class="card">
        <form action="acceptAdmin.jsp">
            <button type="submit" class="btn"> Accepted Users</button>
        </form>
    </div>
</div>

<div class="logout">
    <a href="admin.jsp">Logout</a>
</div>
<br><br><br><br><br><br><br><br><br><br><br><br>
<footer>
    2025 Software Puzzle | Secure Computing Simulation
</footer>

</body>
</html>
