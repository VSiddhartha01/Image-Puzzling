<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import = "java.util.Date,java.text.SimpleDateFormat"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration | Software Puzzle</title>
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

/* Navigation Bar */
nav {
    display: flex;
    justify-content: center;
    gap: 20px;
    padding: 15px 0;
    background: rgba(255,255,255,0.05);
    backdrop-filter: blur(10px);
    border-bottom: 1px solid rgba(255,255,255,0.1);
}

nav a {
    color: #00e5ff;
    text-decoration: none;
    font-weight: 600;
    transition: 0.3s;
}

nav a:hover {
    color: #fff;
    text-shadow: 0 0 10px #00bcd4;
}

/* Registration Card */
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    height: calc(100vh - 70px);
}

.card {
    background: rgba(255,255,255,0.08);
    padding: 40px 50px;
    border-radius: 20px;
    box-shadow: 0 0 25px rgba(0, 255, 255, 0.2);
    backdrop-filter: blur(10px);
    width: 400px;
    animation: floatBox 3s ease-in-out infinite;
}

@keyframes floatBox {
    0% { transform: translateY(0px); }
    50% { transform: translateY(-10px); }
    100% { transform: translateY(0px); }
}

h2 {
    text-align: center;
    color: #00e5ff;
    text-shadow: 0 0 15px #00bcd4;
    margin-bottom: 25px;
}

/* Form Elements */
input[type="text"], input[type="password"], input[type="email"] {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    border-radius: 8px;
    border: none;
    outline: none;
    font-size: 14px;
    color: #fff;
    background: rgba(255,255,255,0.1);
    box-shadow: inset 0 0 5px rgba(0,255,255,0.2);
    transition: 0.3s;
}

input[type="text"]:focus, input[type="password"]:focus, input[type="email"]:focus {
    box-shadow: 0 0 10px #00e5ff;
}

/* Buttons */
input[type="submit"], input[type="reset"] {
    width: 48%;
    padding: 12px;
    margin: 10px 1%;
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

/* Labels */
label {
    font-weight: 600;
    margin-top: 10px;
    display: block;
}
</style>

<script type="text/javascript">
function valid() {
    var name = document.s.unn.value.trim();
    if(name=="") { alert("Enter Name"); document.s.unn.focus(); return false; }

    var pass = document.s.passs.value.trim();
    if(pass=="") { alert("Enter Password"); document.s.passs.focus(); return false; }

    var passRegex = /(?=.*\d)(?=.*[a-z])(?=.*[A-Z]).{8,}/;
    if(!passRegex.test(pass)) {
        alert("Password must have one uppercase, one lowercase, one digit, and at least 8 characters");
        document.s.passs.focus(); return false;
    }

    var mob = document.s.mobb.value.trim();
    if(mob=="") { alert("Enter Mobile Number"); document.s.mobb.focus(); return false; }
    if(isNaN(mob) || mob.length!=10 || !/^[7-9]/.test(mob)) { 
        alert("Enter valid 10-digit mobile number starting with 7, 8, or 9"); 
        document.s.mobb.focus(); return false; 
    }

    var email = document.s.eidd.value.trim();
    if(email=="") { alert("Enter Email"); document.s.eidd.focus(); return false; }
    var emailfilter=/^\w+[\+\.\w-]*@([\w-]+\.)*\w+[\w-]*\.([a-z]{2,4}|\d+)$/i;
    if(!emailfilter.test(email)) { alert("Enter valid Email ID"); document.s.eidd.focus(); return false; }

    return true;
}
</script>
</head>

<body>
<nav>
    <a href="index.jsp">Home</a>
    <a href="admin.jsp">Admin</a>
    <a href="user.jsp">User</a>
</nav>

<div class="container">
<%
    int k=1;
    String val=null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJWB09_2025","root","root");
        Statement st=con.createStatement();
        ResultSet rs=st.executeQuery("select max(userid) from user");
        if(rs.next()) val=rs.getString(1);
    } catch(Exception e){ e.printStackTrace(); }
    if(val!=null){ k=Integer.parseInt(val)+1; }
    
    java.util.Date now = new java.util.Date();
    String strDateNew1 = new SimpleDateFormat("dd/MM/yyyy").format(now);
%>

<div class="card">
    <h2>User Registration</h2>
    <form name="s" action="sign_up1.jsp" method="get" onsubmit="return valid()">
        <label>Name</label>
        <input type="text" name="unn">

        <label>User ID</label>
        <input type="text" name="id" value="<%=k%>" readonly>

        <label>Password</label>
        <input type="password" name="passs">

        <label>Mobile</label>
        <input type="text" name="mobb">

        <label>Email</label>
        <input type="text" name="eidd">

        <label>Date</label>
        <input type="text" name="date" value="<%=strDateNew1%>" readonly>

        <!-- Buttons in one line -->
    <div style="display: flex; justify-content: space-between; margin-top: 15px;">
        <input type="submit" value="Submit" style="width:48%;">
        <input type="reset" value="Clear" style="width:48%;">
    </div>
</form>
</div>
</div>
</body>
</html>
