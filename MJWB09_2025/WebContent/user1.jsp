<%@ page import="java.sql.*"  %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Login</title>
<link rel="stylesheet" href="css/ss.css">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #2980b9, #6dd5fa);
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.login-container {
    background: #fff;
    padding: 40px 50px;
    border-radius: 15px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.3);
    width: 350px;
    text-align: center;
}

.login-container h1 {
    color: #2980b9;
    margin-bottom: 25px;
}

.login-container input[type="text"],
.login-container input[type="password"] {
    width: 100%;
    padding: 12px 15px;
    margin: 10px 0 20px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 1em;
}

.login-container input[type="submit"] {
    width: 100%;
    padding: 12px;
    background-color: #27ae60;
    color: #fff;
    border: none;
    border-radius: 8px;
    font-size: 1em;
    cursor: pointer;
    font-weight: bold;
    transition: 0.3s;
}

.login-container input[type="submit"]:hover {
    background-color: #2ecc71;
}

.error-msg {
    color: red;
    font-size: 0.9em;
    margin-top: 10px;
}
</style>
</head>

<body>

<div class="login-container">
    <h1>User Login</h1>
    <form method="post">
        <input type="text" name="email" placeholder="Enter your email" required>
        <input type="password" name="pass" placeholder="Enter your password" required>
        <input type="submit" value="Login">
    </form>

<%
Connection con = null;
Statement st = null;
String a = null;

String a1=request.getParameter("email");
String b=request.getParameter("pass");

if(a1 != null && b != null){ // Only execute on form submission
    session.setAttribute("ma", a1);
    session.setAttribute("email", a1);
    System.out.println("user email="+a1);

    ResultSet rs=null;
    try{
        Class.forName("com.mysql.jdbc.Driver"); 
        con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJWB09_2025","root","root");
        st = con.createStatement();
        String qry="select * from user where email='"+a1+"'&& pass='"+b+"'";
        String qry1="select userid from user where name='"+a1+"'";
        rs=st.executeQuery(qry);
        if(rs.next())
        {
            a=rs.getString("userid");		
            session.setAttribute("a",a);
            response.sendRedirect("user2.jsp");
            System.out.println("uid="+a);
        }
        else
        {
%>
            <div class="error-msg">Enter correct email id and password</div>
<%
        }

        Statement st1=con.createStatement();
        ResultSet rs1=st1.executeQuery(qry1);
        while(rs1.next())
        {
            a=rs1.getString(1);
            session.setAttribute("a",a);
            System.out.println("userid="+a);
        }

    }catch(Exception e2){
%>
        <div class="error-msg"><%= e2.getMessage() %></div>
<%
    }
}
%>

</div>

</body>
</html>
