<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Upload Successful | Software Puzzle</title>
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

.success-box {
    text-align: center;
    background: rgba(255,255,255,0.08);
    padding: 50px;
    border-radius: 20px;
    box-shadow: 0 0 25px rgba(0,255,255,0.2);
    width: 450px;
    animation: fadeIn 1s ease-in-out;
    position: relative;
    overflow: hidden;
}

.success-box::before {
    content: '';
    position: absolute;
    top: -50%;
    left: -50%;
    width: 200%;
    height: 200%;
    background: linear-gradient(120deg, transparent, rgba(0,255,255,0.2), transparent);
    transform: rotate(45deg);
    opacity: 0;
    transition: 0.6s;
}

.success-box:hover::before {
    opacity: 1;
}

h2 {
    color: #00e5ff;
    font-size: 28px;
    margin-bottom: 10px;
}

.checkmark {
    font-size: 70px;
    color: #00e6ac;
    margin-bottom: 15px;
    animation: pop 0.8s ease-in-out;
}

p {
    font-size: 16px;
    color: #ddd;
    margin-bottom: 30px;
}

button {
    background: linear-gradient(90deg, #00e6ac, #00bcd4);
    color: #000;
    font-weight: 600;
    padding: 12px 25px;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: linear-gradient(90deg, #00bcd4, #00e6ac);
    box-shadow: 0 0 20px rgba(0,255,255,0.4);
}

.nav-links {
    margin-top: 25px;
}

.nav-links a {
    color: #00e5ff;
    text-decoration: none;
    margin: 0 8px;
    font-weight: 600;
    transition: 0.3s;
}

.nav-links a:hover {
    color: #fff;
    text-shadow: 0 0 10px #00e5ff;
}

@keyframes pop {
    0% { transform: scale(0.5); opacity: 0; }
    100% { transform: scale(1); opacity: 1; }
}

@keyframes fadeIn {
    0% { opacity: 0; transform: translateY(40px); }
    100% { opacity: 1; transform: translateY(0); }
}

footer {
    position: absolute;
    bottom: 10px;
    color: #aaa;
    font-size: 13px;
}
</style>
</head>

<body>

<div class="success-box">
    <div class="checkmark"></div>
    <h2>File Uploaded Successfully!</h2>
    <p>Your file has been securely stored in the database.</p>
    <button onclick="window.location.href='adminhome.jsp'">Back to Dashboard</button>
    
   <div class="nav-links" style="text-align:center; margin-top:25px;">
    <button onclick="window.location.href='fileupload.jsp'"> Upload Another File</button>
    <button onclick="window.location.href='puzzlereq.jsp'">View Puzzle Requests</button>
    <button onclick="window.location.href='acceptAdmin.jsp'">Accepted Users</button>
    <button onclick="window.location.href='userreq.jsp'">User Requests</button>
</div>

<style>
.nav-links button {
    background: linear-gradient(90deg, #00e6ac, #00bcd4);
    color: #000;
    font-weight: 600;
    padding: 10px 20px;
    margin: 8px;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    transition: 0.3s;
}

.nav-links button:hover {
    background: linear-gradient(90deg, #00bcd4, #00e6ac);
    box-shadow: 0 0 15px rgba(0,255,255,0.3);
}
</style>

<footer>2025 Software Puzzle | Secure Computing Framework</footer>

</body>
</html>
