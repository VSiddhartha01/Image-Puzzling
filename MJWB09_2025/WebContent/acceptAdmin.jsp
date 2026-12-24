<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin | Accepted Users</title>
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

/* Header */
header {
    text-align: center;
    padding: 25px 0;
    color: #00e5ff;
    text-shadow: 0 0 15px #00bcd4;
}

/* Navigation buttons */
nav {
    text-align: center;
    margin-bottom: 20px;
}

nav button {
    background: linear-gradient(90deg, #00e6ac, #00bcd4);
    color: #000;
    font-weight: 600;
    padding: 12px 25px;
    margin: 5px;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    transition: 0.3s;
}

nav button:hover {
    background: linear-gradient(90deg, #00bcd4, #00e6ac);
    box-shadow: 0 0 15px rgba(0,255,255,0.3);
}

/* Container */
.container {
    width: 90%;
    margin: auto;
    overflow-x: auto;
}

/* Table */
h2 {
    text-align: center;
    margin: 20px 0;
    color: #00e5ff;
    text-shadow: 0 0 10px #00bcd4;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: rgba(255,255,255,0.05);
    border-radius: 10px;
    overflow: hidden;
    margin-bottom: 40px;
}

table th, table td {
    padding: 15px;
    text-align: center;
    border-bottom: 1px solid rgba(255,255,255,0.1);
}

table th {
    background: rgba(0,255,255,0.1);
}

table tr:hover {
    background: rgba(0,255,255,0.2);
}

/* Footer */
footer {
    text-align: center;
    padding: 15px;
    color: #aaa;
    margin-top: 50px;
}
</style>
</head>
<body>

<header>
    <h2>Accepted Users</h2>
</header>

<nav>
    <button onclick="window.location.href='fileupload.jsp'">Upload Files</button>
    <button onclick="window.location.href='puzzlereq.jsp'">Puzzle Requests</button>
    <button onclick="window.location.href='userreq.jsp'">User Requests</button>
    <button onclick="window.location.href='admin.jsp'">Logout</button>
</nav>

<div class="container">
    <table>
        <tr>
            <th>Name</th>
            <th>User ID</th>
            <th>Mobile</th>
            <th>Email</th>
            <th>Status</th>
        </tr>
        <%
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/MJWB09_2025","root","root");
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM user WHERE accept='accept'");
        while(rs.next()) {
            String name = rs.getString("name");
            String userid = rs.getString("userid");
            String mobile = rs.getString("mobile");
            String email = rs.getString("email");
            String status = rs.getString("accept");
        %>
        <tr>
            <td><%=name%></td>
            <td><%=userid%></td>
            <td><%=mobile%></td>
            <td><%=email%></td>
            <td><%=status%></td>
        </tr>
        <%
        }
        con.close();
        %>
    </table>
</div>

<footer>
    © 2025 Software Puzzle | Admin Panel
</footer>

</body>
</html>
