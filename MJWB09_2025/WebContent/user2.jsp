<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Homepage | Software Puzzle</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
/* General body */
body {
    margin: 0;
    padding: 0;
    font-family: 'Poppins', sans-serif;
    background: radial-gradient(circle at top left, #0f2027, #203a43, #2c5364);
    color: #fff;
    min-height: 100vh;
}

/* Navigation Bar */
.navbar {
    display: flex;
    justify-content: center;
    gap: 30px;
    padding: 20px 0;
    background: rgba(255,255,255,0.05);
    backdrop-filter: blur(8px);
    box-shadow: 0 0 15px rgba(0,255,255,0.2);
}

.navbar a {
    text-decoration: none;
    color: #00e5ff;
    font-weight: 600;
    font-size: 16px;
    padding: 10px 20px;
    border-radius: 8px;
    transition: 0.3s;
}

.navbar a:hover {
    background: rgba(0, 255, 255, 0.2);
    color: #fff;
    box-shadow: 0 0 15px rgba(0, 255, 255, 0.5);
}

/* Container */
.container {
    text-align: center;
    margin-top: 80px;
}

/* Welcome Card */
.welcome-card {
    display: inline-block;
    background: rgba(255,255,255,0.08);
    padding: 40px 50px;
    border-radius: 20px;
    box-shadow: 0 0 20px rgba(0,255,255,0.1);
    backdrop-filter: blur(6px);
    transition: 0.3s;
}

.welcome-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 0 30px rgba(0,255,255,0.3);
}

/* User ID */
.welcome-card h2 {
    font-size: 28px;
    color: #00e5ff;
    text-shadow: 0 0 10px #00bcd4;
    margin-bottom: 20px;
}

/* Modules Buttons */
.modules {
    margin-top: 40px;
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 25px;
}

.module-btn {
    background: rgba(255,255,255,0.05);
    color: #00e5ff;
    border: none;
    padding: 18px 30px;
    font-size: 16px;
    font-weight: 600;
    border-radius: 15px;
    cursor: pointer;
    text-decoration: none;
    transition: 0.3s;
    box-shadow: 0 0 10px rgba(0,255,255,0.2);
}

.module-btn:hover {
    background: #00e5ff;
    color: #0f2027;
    box-shadow: 0 0 25px rgba(0,255,255,0.5);
}
</style>
</head>

<body>

<%
    String s = (String)session.getAttribute("a");
%>

<!-- Navigation Bar -->
<div class="navbar">
    <a href="user2.jsp">Home</a>
    <a href="viewprofile.jsp">User Profile</a>
    <a href="adminfiles.jsp">Admin Files</a>
    <a href="adminresponse.jsp">Admin Response</a>
    <a href="user.jsp">Logout</a>
</div>

<div class="container">
    <!-- Welcome Card -->
    <div class="welcome-card">
        <h2>Welcome, User ID: <%= s %></h2>
        <p>Select an option below to continue</p>
    </div>

    <!-- Modules -->
    <div class="modules">
        <a href="user2.jsp" class="module-btn">Home</a>
        <a href="viewprofile.jsp" class="module-btn">Profile</a>
        <a href="adminfiles.jsp" class="module-btn">Admin Files</a>
        <a href="adminresponse.jsp" class="module-btn">Admin Response</a>
        <a href="user.jsp" class="module-btn">Logout</a>
    </div>
</div>

</body>
</html>
