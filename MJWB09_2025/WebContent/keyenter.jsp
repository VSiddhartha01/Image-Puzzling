<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Key Verification</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(to right, #6a11cb, #2575fc);
    margin: 0;
    padding: 0;
    color: #fff;
}

/* Navigation */
.navbar {
    display: flex;
    justify-content: center;
    gap: 25px;
    background: rgba(0,0,0,0.2);
    padding: 12px 0;
    border-radius: 0 0 15px 15px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.3);
    margin-bottom: 40px;
}

.navbar a {
    color: #fff;
    text-decoration: none;
    font-weight: 600;
    padding: 6px 12px;
    border-radius: 5px;
    transition: 0.3s;
}

.navbar a:hover {
    background: rgba(255,255,255,0.2);
}

/* Card Container */
.card {
    background: rgba(255,255,255,0.1);
    padding: 40px 30px;
    max-width: 400px;
    margin: 0 auto;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.4);
    text-align: center;
}

/* Heading */
.card h2 {
    margin-bottom: 25px;
    color: #fff;
}

/* Input */
.card input[type="password"] {
    width: 80%;
    padding: 10px;
    border-radius: 8px;
    border: none;
    margin-bottom: 20px;
    font-size: 16px;
}

/* Buttons */
.card input[type="submit"] {
    padding: 10px 25px;
    font-size: 16px;
    border-radius: 8px;
    border: none;
    background: #00e5ff;
    font-weight: 600;
    color: #000;
    cursor: pointer;
    transition: 0.3s;
}

.card input[type="submit"]:hover {
    background: #00bcd4;
    color: #fff;
}
</style>
</head>
<body>

<%
    String s = (String) session.getAttribute("a");
%>

<!-- Navigation -->
<div class="navbar">
    <a href="user2.jsp">Home</a>
    <a href="viewprofile.jsp">USERProfile</a>
    <a href="adminfiles.jsp">Admin Files</a>
    <a href="adminresponse.jsp">Admin Response</a>
    <a href="user.jsp">LogOut</a>
</div>

<!-- Card -->
<div class="card">
    <h2>Verify Your Key</h2>
    <p>Your Id: <strong><%= s %></strong></p>
    <form action="keyverify.jsp" method="post">
        <input type="password" name="key" placeholder="Enter Key" required><br>
        <input type="submit" value="Validate">
    </form>
</div>

</body>
</html>
