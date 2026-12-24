<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Profile</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(to right, #2c3e50, #4ca1af);
    margin: 0;
    padding: 0;
    color: #fff;
}

/* Navigation */
.navbar {
    display: flex;
    justify-content: center;
    gap: 30px;
    background: rgba(0,0,0,0.2);
    padding: 15px 0;
    box-shadow: 0 4px 10px rgba(0,0,0,0.3);
}

.navbar a {
    color: #00e5ff;
    text-decoration: none;
    font-weight: 600;
    transition: 0.3s;
    padding: 5px 10px;
    border-radius: 5px;
}

.navbar a:hover {
    background: rgba(0,255,255,0.2);
    color: #fff;
}

/* Container */
.container {
    max-width: 800px;
    margin: 50px auto;
    padding: 20px;
    background: rgba(255,255,255,0.1);
    border-radius: 15px;
    box-shadow: 0 0 15px rgba(0,255,255,0.2);
    text-align: center;
}

/* Heading */
.container h2 {
    color: #00e5ff;
    margin-bottom: 20px;
}

/* Table */
.user-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

.user-table th, .user-table td {
    padding: 12px 15px;
    border-radius: 8px;
}

.user-table th {
    background: rgba(0,255,255,0.3);
    color: #fff;
}

.user-table td {
    background: rgba(255,255,255,0.1);
    color: #fff;
    transition: 0.3s;
}

.user-table td:hover {
    background: rgba(0,255,255,0.3);
    font-weight: 600;
}

/* Page footer */
footer {
    text-align: center;
    margin-top: 50px;
    font-size: 14px;
    color: #ccc;
}
</style>
</head>
<body>

<%
    String s=(String)session.getAttribute("a");
%>

<!-- Navigation -->
<div class="navbar">
    <a href="user2.jsp">Home</a>
    <a href="viewprofile.jsp">USER Profile</a>
    <a href="adminfiles.jsp">Admin Files</a>
    <a href="adminresponse.jsp">Admin Response</a>
    <a href="user.jsp">Logout</a>
</div>

<div class="container">
    <h2>Your Id is: <%=s %></h2>

    <strong><em style="text-decoration: underline; color:#ffcc00;">User View Data</em></strong>

    <table class="user-table" align="center">
        <tr>
            <th>Name</th>
            <th>UserId</th>
            <th>Password</th>
            <th>Mobile</th>
            <th>Email</th>
        </tr>
<%
String name=null, userid=null, password=null, mobile=null, email=null;

try
{
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJWB09_2025","root","root");
    PreparedStatement ps=con.prepareStatement("select * from user where userid='"+s+"'");
    ResultSet rs=ps.executeQuery();

    while(rs.next())
    {
        name=rs.getString(1); 
        userid=rs.getString(2);
        password=rs.getString(3);
        mobile=rs.getString(4);
        email=rs.getString(5);
%>
        <tr>
            <td><%=name%></td>
            <td><%=userid%></td>
            <td><%=password%></td>
            <td><%=mobile%></td>
            <td><%=email%></td>
        </tr>
<%
    }
} 
catch(Exception e1)
{
    out.println("<tr><td colspan='5'>Error: "+ e1.getMessage() +"</td></tr>");
}
%>
    </table>
</div>

<footer>
    © 2025 Software Puzzle | User Profile
</footer>

</body>
</html>
