<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Assign Puzzle | Software Puzzle</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Poppins', sans-serif;
    background: radial-gradient(circle at top left, #0f2027, #203a43, #2c5364);
    color: #fff;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    flex-direction: column;
}

header {
    text-align: center;
    margin: 20px 0;
    color: #00e5ff;
    text-shadow: 0 0 15px #00bcd4;
}

.container {
    background: rgba(255,255,255,0.08);
    padding: 40px 50px;
    border-radius: 20px;
    box-shadow: 0 0 25px rgba(0,255,255,0.2);
    backdrop-filter: blur(10px);
    width: 400px;
    animation: floatBox 2s ease-in-out;
}

@keyframes floatBox {
    0% { transform: translateY(-20px); opacity:0; }
    100% { transform: translateY(0); opacity:1; }
}

form h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #00e5ff;
    text-shadow: 0 0 10px #00bcd4;
}

label {
    font-weight: 600;
    display: block;
    margin: 12px 0 5px;
}

input[type="text"], select, input[type="file"] {
    width: 100%;
    padding: 10px;
    border-radius: 8px;
    border: none;
    outline: none;
    font-size: 14px;
    color: #fff;
    background: rgba(255,255,255,0.1);
    margin-bottom: 10px;
    box-shadow: inset 0 0 5px rgba(0,255,255,0.2);
    transition: 0.3s;
}

input[type="text"]:focus, select:focus, input[type="file"]:focus {
    box-shadow: 0 0 10px #00e5ff;
}

input[type="submit"] {
    width: 100%;
    padding: 12px;
    margin-top: 15px;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    font-weight: bold;
    color: #fff;
    background: linear-gradient(90deg, #00bcd4, #007bff);
    box-shadow: 0 0 10px rgba(0,255,255,0.3);
    transition: 0.3s;
}

input[type="submit"]:hover {
    background: linear-gradient(90deg, #007bff, #00bcd4);
    transform: scale(1.05);
    box-shadow: 0 0 20px rgba(0,255,255,0.4);
}
</style>

<script>
var d = new Date();

function setFileDetails(input) {
    document.getElementById('filename').value = input.value.split('\\').pop().split('/').pop();
    document.getElementById('filexe').value = input.value.split('.').pop();
    document.getElementById('dfile').value = d.toLocaleString();
}
</script>
</head>

<body>

<header>
    <h2>Assign Puzzle to User</h2>
</header>

<div class="container">
<%
 String uid=request.getParameter("uid");
 String fname=request.getParameter("fname");
 session.setAttribute("uid", uid);
 session.setAttribute("fname", fname);
%>

<form action="Puzzlesended" method="post" enctype="multipart/form-data">
    <label>User ID</label>
    <input type="text" name="uid" value="<%=uid%>" readonly>

    <label>File Name</label>
    <input type="text" name="fname" value="<%=fname%>" readonly>

    <label>Select Puzzle Size</label>
    <select name="psel">
        <option value="2">2x2</option>
        <option value="5">5x5</option>
        <option value="7">7x7</option>
        <option value="10">10x10</option>
    </select>

    <label>Upload Image</label>
    <input type="file" name="image" onchange="setFileDetails(this)">

    <label>Image Name</label>
    <input type="text" id="filename" readonly>

    <label>Image Format</label>
    <input type="text" id="filexe" readonly>

    <label>Date of Upload</label>
    <input type="text" id="dfile" readonly>

    <input type="submit" value="Submit">
</form>
</div>

</body>
</html>
