<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Puzzle Page</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(to right, #1e3c72, #2a5298);
    margin: 0;
    padding: 0;
    color: #fff;
}

/* Navigation Bar */
.navbar {
    display: flex;
    justify-content: center;
    gap: 25px;
    background: rgba(0,0,0,0.2);
    padding: 12px 0;
    border-radius: 0 0 15px 15px;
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

/* Page Title */
h2 {
    text-align: center;
    margin-bottom: 30px;
}

/* Table Styling */
.table-container {
    max-width: 900px;
    margin: 0 auto 50px auto;
    background: rgba(255,255,255,0.1);
    padding: 20px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.4);
}

table {
    width: 100%;
    border-collapse: collapse;
    color: #fff;
}

th, td {
    padding: 12px 15px;
    text-align: center;
    border-bottom: 1px solid rgba(255,255,255,0.3);
}

th {
    background-color: rgba(255,255,255,0.2);
    font-weight: 600;
    border-radius: 10px;
}

tr:hover {
    background-color: rgba(255,255,255,0.1);
}

a.solve-link {
    display: inline-block;
    padding: 6px 12px;
    background-color: #00e5ff;
    color: #000;
    font-weight: 600;
    text-decoration: none;
    border-radius: 8px;
    transition: 0.3s;
}

a.solve-link:hover {
    background-color: #00bcd4;
    color: #fff;
}
</style>
</head>
<body>

<%
    String s = (String) session.getAttribute("a");
%>

<!-- Navigation -->
<div class="navbar">
    <a href="user2.jsp">Home</a>
    <a href="viewprofile.jsp">USERProfile</a>
    <a href="adminfiles.jsp">Admin Files</a>
    <a href="adminresponse.jsp">Admin Response</a>
    <a href="user.jsp">LogOut</a>
</div>

<h2>Your Id is: <%= s %></h2>

<div class="table-container">
    <table>
        <tr>
            <th>Puzzle Level</th>
            <th>File Name</th>
            <th>Image Name</th>
            <th>Format</th>
            <th>Solve</th>
        </tr>
        <%
            Connection con = null;
            Statement st = null;
            String b = "Not Solved";
            String pcat = "", filename = "", imgname = "", format = "";
            ResultSet rs = null;
            try {
                Class.forName("com.mysql.jdbc.Driver"); 
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/MJWB09_2025","root","root");
                st = con.createStatement();
                String qry = "select * from puzzleinfo where userid='" + s + "' && status='" + b + "'";
                rs = st.executeQuery(qry);
                while(rs.next()) {
                    pcat = rs.getString(1);
                    filename = rs.getString(3);
                    imgname = rs.getString(4);
                    format = rs.getString(7);
        %>
        <tr>
            <td><%= pcat %></td>
            <td><%= filename %></td>
            <td><%= imgname %></td>
            <td><%= format %></td>
            <td><a class="solve-link" href="puzzlesove.jsp?imagname=<%=imgname%>&pcat=<%=pcat%>&fname=<%=filename%>">Solve</a></td>
        </tr>
        <% 
                } 
            } catch(Exception e2) {
                out.println(e2.getMessage());
            } 
        %>
    </table>
</div>

</body>
</html>
