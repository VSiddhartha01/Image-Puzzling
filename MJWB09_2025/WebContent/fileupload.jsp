<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin File Upload | Software Puzzle</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Poppins', sans-serif;
    background: radial-gradient(circle at top left, #0f2027, #203a43, #2c5364);
    color: #fff;
    min-height: 100vh;
}
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 80vh;
}
.upload-box {
    background: rgba(255, 255, 255, 0.08);
    padding: 40px;
    border-radius: 20px;
    box-shadow: 0 0 25px rgba(255, 255, 255, 0.1);
    width: 420px;
    text-align: left;
}
.upload-box h3 {
    text-align: center;
    margin-bottom: 25px;
    color: #00e6ac;
}
.upload-box label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
}
.upload-box input[type="text"],
.upload-box input[type="file"] {
    width: 100%;
    padding: 10px;
    border: none;
    border-radius: 10px;
    margin-bottom: 20px;
    background: rgba(255, 255, 255, 0.15);
    color: #fff;
}
.upload-box input[type="submit"] {
    width: 100%;
    padding: 10px;
    background: #00e6ac;
    color: #000;
    border: none;
    border-radius: 10px;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.3s;
}
.upload-box input[type="submit"]:hover {
    background: #00b386;
}
.nav-links {
    text-align: center;
    margin-top: 15px;
}
.nav-links a {
    color: #00e6ac;
    text-decoration: none;
    margin: 0 5px;
}
footer {
    text-align: center;
    padding: 20px;
    color: #aaa;
}
</style>

<script type="text/javascript">
function validateForm() {
    var file = document.forms["myForm"]["Upload"].value;
    if (file == null || file == "") {
        alert("Please choose a file before uploading.");
        return false;
    }
    return true;
}

// Generate a random 64-bit key in hexadecimal form (e.g., 0xA7B3F29C8D4E6F10)
function generate64BitKey() {
    let key = "0x";
    for (let i = 0; i < 16; i++) {
        key += Math.floor(Math.random() * 16).toString(16).toUpperCase();
    }
    document.getElementById("publicKey").value = key;
}
</script>
</head>

<body onload="generate64BitKey()">

<header>
    <h2 style="text-align:center; padding-top:30px;">Software Puzzle | Admin File Upload</h2>
</header>

<div class="container">
    <div class="upload-box">
        <h3> Upload File </h3>
        <form action="FileUpload" method="post" name="myForm" enctype="multipart/form-data" onsubmit="return validateForm()">
            <label>Admin Name</label>
            <input type="text" name="Uname" value="Admin" readonly>

            <label>Public Key </label>
            <input type="text" name="publicKey" id="publicKey" readonly>

            <label>Select File</label>
            <input type="file" name="Upload" />

            <input type="submit" value="Upload File">
        </form>

        <div class="nav-links">
            <a href="puzzlereq.jsp"> Puzzle Requests</a> |
            <a href="acceptAdmin.jsp"> Accepted Users</a> |
            <a href="userreq.jsp">User Requests</a> |
            
            <a href="admin.jsp"> Logout</a>
        </div>
    </div>
</div>

<footer>
     2025 Software Puzzle | Secure File Management
</footer>

</body>
</html>