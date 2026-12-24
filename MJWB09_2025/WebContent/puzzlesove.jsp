<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Software Puzzle</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="css/pure-min.css">
<link rel="stylesheet" href="css/grids-responsive-min.css">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(120deg, #2980b9, #6dd5fa);
    margin: 0;
    padding: 0;
    color: #333;
}

.container {
    max-width: 1100px;
    margin: 50px auto;
    padding: 20px;
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
    text-align: center;
}

h1 {
    font-size: 2.5em;
    color: #2980b9;
    margin-bottom: 20px;
}

h2 {
    color: #27ae60;
}

.puzzle-area {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-around;
    margin-top: 20px;
}

#puzzle-containment {
    width: 100%;
    background: #f9f9f9;
    border-radius: 10px;
    padding: 15px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    margin-top: 20px;
}

img#source_image {
    max-width: 100%;
    border-radius: 10px;
    border: 2px solid #ddd;
}

.pure-button {
    margin: 10px 5px;
    padding: 10px 20px;
    font-size: 1em;
    border-radius: 8px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
}

.pure-button:hover {
    opacity: 0.8;
}

.restart-puzzle {
    background-color: #27ae60;
    color: #fff;
    border: none;
}

.restart-puzzle:hover {
    background-color: #2ecc71;
}

a.download-btn {
    display: inline-block;
    margin-top: 15px;
    padding: 8px 15px;
    color: #fff;
    background: #2980b9;
    border-radius: 6px;
    text-decoration: none;
    transition: 0.3s;
}

a.download-btn:hover {
    background: #3498db;
}

#puzzle_solved {
    display: none;
    margin-top: 20px;
    padding: 20px;
    background: #dff0d8;
    color: #3c763d;
    border-radius: 10px;
    font-size: 1.2em;
}

@media (max-width: 768px) {
    h1 { font-size: 2em; }
    .pure-button { font-size: 0.9em; padding: 8px 16px; }
}
</style>
</head>
<body>

<%
String s = (String) session.getAttribute("a");
String imgname = request.getParameter("imagname");
String pcat = request.getParameter("pcat");
String fname = request.getParameter("fname");
%>

<div class="container">
    <h1>Welcome, <%= s %></h1>
    <h2>Puzzle Level: <%= pcat %> x <%= pcat %></h2>

    <div id="puzzle-containment">
        <div class="pure-g">
            <div class="pure-u-1 pure-u-md-1-2">
                <img id="source_image" src="puzzle_images/<%= imgname %>" alt="Puzzle Image">
                <a class="pure-button restart-puzzle" data-grid="<%= pcat %>">Reset Puzzle</a>
            </div>
            <div class="pure-u-1 pure-u-md-1-2">
                <div id="pile">
                    <div id="puzzle_solved">
                        <h2>Well done!</h2>
                        <%
                        try {
                            Class.forName("com.mysql.jdbc.Driver");
                            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJWB09_2025","root","root");
                            PreparedStatement ps=con.prepareStatement("update puzzleinfo set status='solved' where userid='"+s+"' and status='Not Solved'");
                            ps.executeUpdate();
                        } catch(Exception e) {
                            out.println(e.getMessage());
                        }
                        %>
                        <a class="download-btn" href="Files/<%= fname %>" download>Download <%= fname %></a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="js/jquery-1.12.1.js"></script>
<script src="js/jquery-ui.min.js"></script>
<script src="js/jquery.snap-puzzle.js"></script>
<script>
function start_puzzle(gridSize){
    $('#puzzle_solved').hide();
    $('#source_image').snapPuzzle({
        rows: gridSize, 
        columns: gridSize,
        pile: '#pile',
        containment: '#puzzle-containment',
        onComplete: function(){
            $('#source_image').fadeOut(150).fadeIn();
            $('#puzzle_solved').show();
        }
    });
}

$(function(){
    start_puzzle(<%= pcat %>);

    $('.restart-puzzle').click(function(){
        $('#source_image').snapPuzzle('destroy');
        start_puzzle($(this).data('grid'));
    });

    $(window).resize(function(){
        $('#pile').height($('#source_image').height());
        $('#source_image').snapPuzzle('refresh');
    });
});
</script>

</body>
</html>
