<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin Dashboard - Software Puzzle</title>
<link rel="stylesheet" href="css/ss.css">
<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f7f8;
    margin: 0;
    padding: 0;
}

header {
    background-color: #2c3e50;
    color: #fff;
    padding: 20px 0;
    text-align: center;
    font-size: 2em;
    font-weight: bold;
}

nav {
    display: flex;
    justify-content: center;
    margin: 20px 0;
    gap: 20px;
}

nav a {
    text-decoration: none;
    color: #fff;
    background-color: #2980b9;
    padding: 10px 20px;
    border-radius: 8px;
    transition: 0.3s;
    font-weight: bold;
}

nav a:hover {
    background-color: #1f6391;
}

.container {
    max-width: 900px;
    margin: 30px auto;
    background-color: #fff;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}

h3 {
    color: #c0392b;
    text-decoration: underline;
    margin-bottom: 20px;
    text-align: center;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

th, td {
    padding: 12px 15px;
    text-align: center;
    border-bottom: 1px solid #ddd;
    font-size: 1em;
}

th {
    background-color: #2980b9;
    color: #fff;
}

tr:hover {
    background-color: #f1f1f1;
}

a.status-link {
    color: #27ae60;
    font-weight: bold;
    text-decoration: none;
}

a.status-link:hover {
    text-decoration: underline;
}
</style>
</head>
<body>

<header>
    A Software Puzzle - Admin Dashboard
</header>

<nav>
    <a href="fileupload.jsp">Upload</a>
    <a href="puzzlereq.jsp">File Requests</a>
    <a href="userreq.jsp">User Requests</a>
    <a href="acceptAdmin.jsp">Accepted Users</a>
    <a href="admin.jsp">Logout</a>
</nav>

<div class="container">
    <h3>Admin Acceptance</h3>
    
    <table>
        <tr>
            <th>User Id</th>
            <th>File Name</th>
            <th>Status</th>
        </tr>
        <%
        String x1=null,x2=null,x3=null;
        Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJWB09_2025","root","root");
        Statement st=con.createStatement();
        ResultSet rs=st.executeQuery("select * from userrequsets where status='Waiting'");
        while(rs.next()) {
            x1=rs.getString(1);
            x2=rs.getString(2);
            x3=rs.getString(3);
        %>
        <tr>
            <td><%=x1%></td>
            <td><%=x2%></td>
            <td><a class="status-link" href="puzzlesel.jsp?uid=<%=x1%>&fname=<%=x2%>"><%=x3%></a></td>
        </tr>
        <%
        }
        %>
    </table>
</div>

</body>
</html>
