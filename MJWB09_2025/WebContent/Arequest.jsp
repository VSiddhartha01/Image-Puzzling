<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.Connection.Dbconnection"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Request Status - Software Puzzle</title>
<link rel="stylesheet" href="css/ss.css">
<style>
body {
    margin: 0;
    padding: 0;
    font-family: "Arial", sans-serif;
    background: linear-gradient(135deg, #f6d365, #fda085);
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
    color: #27ae60;
    font-size: 2em;
    margin-bottom: 20px;
}

.error {
    color: #e74c3c;
}

a.button {
    display: inline-block;
    padding: 12px 25px;
    background-color: #2980b9;
    color: #fff;
    border-radius: 8px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

a.button:hover {
    background-color: #1f5f8b;
}
</style>
</head>
<body>
<%
String uid=request.getParameter("uid");
String filename=request.getParameter("filename");
String status="Waiting";

Dbconnection db=new Dbconnection();
Connection con=db.getConnection();

PreparedStatement ps=con.prepareStatement("insert into MJWB09_2025.userrequsets values(?,?,?)");
ps.setString(1, uid);
ps.setString(2, filename);
ps.setString(3, status);

int i=ps.executeUpdate();
%>

<div class="container">
<%
if(i==1){
%>
    <h2> Your request has been successfully sent to Admin</h2>
    <p>Admin will review your request and update the access status.</p>
    <br>
    <a class="button" href="user2.jsp">Back to Home</a>
<%
} else {
%>
    <h2 class="error">Request Failed</h2>
    <p>Something went wrong. Please try again.</p>
    <br>
    <a class="button" href="keyenter.jsp">Try Again</a>
<%
}
%>
</div>
</body>
</html>
