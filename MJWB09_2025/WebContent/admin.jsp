<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Login | Software Puzzle</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Poppins', sans-serif;
    background: radial-gradient(circle at top left, #0f2027, #203a43, #2c5364);
    color: #fff;
    height: 100vh;
    overflow: hidden;
}

.container {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.login-box {
    background: rgba(255, 255, 255, 0.08);
    padding: 50px 60px;
    border-radius: 20px;
    box-shadow: 0 0 25px rgba(0, 255, 255, 0.2);
    backdrop-filter: blur(10px);
    text-align: center;
    width: 380px;
    position: relative;
    animation: floatBox 3s ease-in-out infinite;
}

@keyframes floatBox {
    0% { transform: translateY(0px); }
    50% { transform: translateY(-10px); }
    100% { transform: translateY(0px); }
}

h2 {
    font-size: 30px;
    letter-spacing: 1.5px;
    margin-bottom: 20px;
    color: #00e5ff;
    text-shadow: 0 0 15px #00bcd4;
}

label {
    font-weight: 600;
    display: block;
    margin: 15px 0 5px;
    color: #ddd;
}

input[type="text"], input[type="password"] {
    width: 100%;
    padding: 12px;
    border-radius: 8px;
    border: none;
    outline: none;
    font-size: 14px;
    color: #fff;
    background: rgba(255,255,255,0.1);
    box-shadow: inset 0 0 5px rgba(0,255,255,0.2);
    transition: 0.3s;
}

input[type="text"]:focus, input[type="password"]:focus {
    box-shadow: 0 0 10px #00e5ff;
}

.button-group {
    display: flex;
    justify-content: center;
    gap: 20px;
    margin-top: 25px;
}

input[type="submit"], input[type="reset"] {
    flex: 1;
    padding: 12px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-weight: bold;
    color: #fff;
    background: linear-gradient(90deg, #00bcd4, #007bff);
    box-shadow: 0 0 10px rgba(0, 255, 255, 0.3);
    transition: 0.3s;
}

input[type="submit"]:hover, input[type="reset"]:hover {
    background: linear-gradient(90deg, #007bff, #00bcd4);
    transform: scale(1.05);
    box-shadow: 0 0 20px rgba(0, 255, 255, 0.4);
}

a.back {
    display: inline-block;
    margin-top: 15px;
    color: #00e5ff;
    text-decoration: none;
    font-weight: 600;
}

a.back:hover {
    text-shadow: 0 0 10px #00e5ff;
}

/* Floating puzzle text (visual effect) */
.puzzle {
    position: absolute;
    font-size: 22px;
    opacity: 0.15;
    animation: float 10s linear infinite;
}

@keyframes float {
    from { transform: translateY(0px) rotate(0deg); }
    to { transform: translateY(-1000px) rotate(360deg); }
}

.p1 { left: 10%; animation-delay: 0s; }
</style>

<script type="text/javascript">
function valid() {
    var a = document.s.aname.value.trim();
    if (a == "") {
        alert("Enter Admin Name");
        document.s.aname.focus();
        return false;
    }
    var b = document.s.apass.value.trim();
    if (b == "") {
        alert("Enter Password");
        document.s.apass.focus();
        return false;
    }
    return true;
}
</script>
</head>

<body>
    <div class="container">

        <div class="login-box">
            <h2>Admin Login</h2>
            <form name="s" action="Adminlogin" method="post" onsubmit="return valid()">
                <label for="aname">Admin Name</label>
                <input type="text" name="aname" id="aname" placeholder="Enter admin username">

                <label for="apass">Password</label>
                <input type="password" name="apass" id="apass" placeholder="Enter password">

                <div class="button-group">
                    <input type="submit" value="Login">
                    <input type="reset" value="Reset">
                </div>
            </form>

            <a href="index.jsp" class="back">Back to Home</a>
        </div>

        <!-- Floating puzzle icon -->
        <div class="puzzle p1">Admin</div>
    </div>
</body>
</html>
