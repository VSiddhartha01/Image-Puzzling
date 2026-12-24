<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="com.Connection.Dbconnection" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Files</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(to right, #1f4037, #99f2c8);
    margin: 0;
    padding: 0;
    color: #333;
}

/* Navigation */
.navbar {
    display: flex;
    justify-content: center;
    gap: 30px;
    background: rgba(0,0,0,0.2);
    padding: 15px 0;
    box-shadow: 0 4px 10px rgba(0,0,0,0.3);
    margin-bottom: 40px;
}

.navbar a {
    color: #fff;
    text-decoration: none;
    font-weight: 600;
    padding: 6px 12px;
    border-radius: 5px;
    transition: 0.3s;
}

.navbar a:hover {
    background: rgba(255,255,255,0.2);
}

/* Container */
.container {
    max-width: 900px;
    margin: 0 auto;
    padding: 20px;
    background: rgba(255,255,255,0.1);
    border-radius: 15px;
    box-shadow: 0 0 15px rgba(0,0,0,0.2);
    text-align: center;
}

/* Table */
.table-files {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

.table-files th, .table-files td {
    padding: 12px 15px;
    border-radius: 8px;
}

.table-files th {
    background: rgba(0, 123, 255, 0.6);
    color: #fff;
    text-transform: uppercase;
}

.table-files td {
    background: rgba(255, 255, 255, 0.1);
    transition: 0.3s;
}

.table-files td:hover {
    background: rgba(0,123,255,0.3);
    font-weight: 600;
}

/* Buttons */
.btn-download {
    display: inline-block;
    background: #00e5ff;
    color: #000;
    padding: 6px 12px;
    border-radius: 5px;
    text-decoration: none;
    font-weight: 600;
    transition: 0.3s;
}

.btn-download:hover {
    background: #00bcd4;
    color: #fff;
}

/* Heading */
.container h2 {
    color: #fff;
    margin-bottom: 20px;
}
</style>
</head>
<body>
<%
    String s = (String) session.getAttribute("a");
    String accept = "Waiting"; // Default

    try {
        Connection con2 = Dbconnection.getConnection();
        String sql = "SELECT accept FROM user WHERE userid=?";
        PreparedStatement ps2 = con2.prepareStatement(sql);
        ps2.setString(1, s);
        ResultSet rs = ps2.executeQuery();
        if (rs.next()) {
            accept = rs.getString("accept");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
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
    <h2>Your Id is: <%= s %></h2>

    <table class="table-files" border="1">
        <tr>
            <th>FILETYPE</th>
            <th>FILESIZE</th>
            <th>FILENAME</th>
            <% if ("Accept".equalsIgnoreCase(accept)) { %>
                <th>SECRETKEY</th>
            <% } %>
            <th>FILEDOWNLOAD</th>
        </tr>

        <%
            String owner = "";
            String fileType = "";
            String fileSize = "";
            String filename = "";
            String path = "";
            String Key = "";
            Dbconnection db = new Dbconnection();
            ArrayList<String> al = db.getDetails();
            Iterator it = al.iterator();

            while (it.hasNext()) {
                owner = it.next().toString();
                fileType = it.next().toString();
                fileSize = it.next().toString();
                filename = it.next().toString();
                path = it.next().toString();
                Key = it.next().toString();
        %>
        <tr>
            <td><%= fileType %></td>
            <td><%= fileSize %></td>
            <td><%= filename %></td>
            <% if ("Accept".equalsIgnoreCase(accept)) { %>
                <td><%= Key %></td>
            <% } %>
            <td><a class="btn-download" href="keyenter.jsp">Download</a></td>
        </tr>
        <% } %>
    </table>
</div>

</body>
</html>
