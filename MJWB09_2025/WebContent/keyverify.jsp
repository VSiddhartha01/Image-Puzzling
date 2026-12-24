<%@ page import="com.Connection.Dbconnection"%>
<%@ page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Key Verification - Software Puzzle</title>
<link rel="stylesheet" href="css/ss.css">
<style>
body {
    margin: 0;
    padding: 0;
    font-family: "Arial", sans-serif;
    background: linear-gradient(135deg, #74ebd5, #ACB6E5);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    background-color: rgba(255,255,255,0.95);
    padding: 40px 50px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
    text-align: center;
    max-width: 500px;
}

h2 {
    color: #333;
    margin-bottom: 25px;
}

.success {
    color: #27ae60;
    font-weight: bold;
}

.error {
    color: #e74c3c;
    font-weight: bold;
}

input[type="text"], input[type="submit"] {
    padding: 10px;
    margin: 10px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 1em;
}

input[type="submit"] {
    background-color: #2980b9;
    color: #fff;
    border: none;
    cursor: pointer;
    font-weight: bold;
    transition: 0.3s;
}

input[type="submit"]:hover {
    background-color: #1f5f8b;
}
</style>
</head>
<body>
<div class="container">
<%
String s=(String)session.getAttribute("a");
try {
    String key=request.getParameter("key");
    Dbconnection db=new Dbconnection();
    Connection con=db.getConnection();

    PreparedStatement ps=con.prepareStatement("select Scretkey,filename from MJWB09_2025.uploadtable where Scretkey=?");
    ps.setString(1,key);

    String keyvalue="";
    String filename="";
    ResultSet resultSet=ps.executeQuery();
    if(resultSet.next()) {
        keyvalue=resultSet.getString(1).trim();
        filename=resultSet.getString(2).trim();
    }

    PreparedStatement ps1=con.prepareStatement("select accept from MJWB09_2025.user where userid=?");
    ps1.setString(1,s);

    String ss="";
    ResultSet resultSet1=ps1.executeQuery();
    if(resultSet1.next()) {
        ss=resultSet1.getString(1).trim();
    }

    if(key.equals(keyvalue) && "accept".equalsIgnoreCase(ss)) {
%>
    <h2 class="success">You are Authorized ✅</h2>
    <p>You can now download the file:</p>
    <form action="download" method="post">
        <input type="text" name="filename" value="<%=filename%>"  size="40"><br>
        <input type="submit" value="Download">
    </form>
<%
    } else {
%>
    <h2 class="error">Access Denied </h2>
    <p>You do not have privileges to download this file.</p>
    <p>If you want to download, send a request to the Admin.</p>
    <form action="Arequest.jsp" method="post">
        User ID: <input type="text" name="uid" value="<%=s%>" readonly><br>
        File Name: <input type="text" name="filename" value="<%=filename%>" ><br>
        <input type="submit" value="Send Request to Admin">
    </form>
<%
    }
} catch(Exception e) {
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
}
%>
</div>
</body>
</html>
