<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin Dashboard - Software Puzzle</title>
<link rel="stylesheet" href="css/ss.css">
<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f4f7f8;
    margin: 0;
    padding: 0;
}

header {
    background-color: #2c3e50;
    color: #fff;
    padding: 25px 0;
    text-align: center;
    font-size: 2.2em;
    font-weight: bold;
}

nav {
    display: flex;
    justify-content: center;
    margin: 30px 0;
    gap: 25px;
}

nav a {
    text-decoration: none;
    color: #fff;
    background-color: #2980b9;
    padding: 12px 25px;
    border-radius: 8px;
    font-weight: bold;
    transition: 0.3s;
}

nav a:hover {
    background-color: #1f6391;
}

.container {
    max-width: 700px;
    margin: 40px auto;
    background-color: #fff;
    padding: 30px 40px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    text-align: center;
}

h2 {
    color: #c0392b;
    margin-bottom: 30px;
}

.container a {
    display: inline-block;
    margin: 15px 0;
    padding: 12px 25px;
    background-color: #27ae60;
    color: #fff;
    font-weight: bold;
    text-decoration: none;
    border-radius: 8px;
    transition: 0.3s;
}

.container a:hover {
    background-color: #1e8449;
}
</style>
</head>
<body>

<header>
    A Software Puzzle - Admin Panel
</header>

<div class="container">
    <h2>Admin Actions</h2>
    <a href="fileupload.jsp">Upload</a><br>
    <a href="puzzlereq.jsp">File Requests</a><br>
    <a href="userreq.jsp">User Requests</a><br>
    <a href="acceptAdmin.jsp">Accepted Users</a><br>
    <a href="admin.jsp">Logout</a><br><br>

    <h2>Puzzle Send To User</h2>
</div>

</body>
</html>
