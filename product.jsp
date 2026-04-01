<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<html>
<head>
    <title>Product List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: aqua;
            padding: 20px;
        }
        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
        }
        th {
            background: #333;
            color: white;
            padding: 12px;
            text-align: center;
        }
        td {
            background-color: #fafafa;
            text-align: center;
            padding: 10px;
            border: 1px solid #ddd;
        }
        tr:nth-child(even) td {
            background-color: #f1f1f1;
        }
        tr:hover td {
            background-color: #ffe4b5;
        }
        img {
            border-radius: 8px;
            box-shadow: 0px 2px 6px rgba(0,0,0,0.2);
        }
         nav {
            background:blue;
            padding: 15px;
            display: flex;
            justify-content: center;
            gap: 25px;
            border-radius: 30px;
        }
        nav a {
            color: #fff;
            text-decoration: none;
            font-weight: bold;
            font-size: 1.1rem;
            padding: 8px 15px;
            border-radius: 25px;
            transition: 0.3s;
        }
        nav a:hover {
            background: yellow;
            color: #000;
        }
        h1{
            text-align: center;
        }
    </style>
</head>
<body>
    
<nav>
    <a href="index.jsp">Home</a>
    <a href="about.jsp">About</a>
    <a href="contact.jsp">Contact</a>
    <a href="product.jsp">Product</a>
    <a href="Feedback.jsp">Feedback</a>
</nav>

<h1>Our Products</h1>
<%
try {
    Class.forName("com.mysql.jdbc.Driver");
    Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/jspdata","root","");    

    out.println("<table>");
    out.println("<tr><th>ID</th><th>Name</th><th>Category</th><th>Price</th><th>Descripition</th><th>Image</th></tr>");

    Statement st = cn.createStatement();
    ResultSet rs = st.executeQuery("select * from prod");

    while(rs.next()) {
        String im = rs.getString(6);
        out.println("<tr>");
        out.println("<td>"+rs.getString(1)+"</td>");
        out.println("<td>"+rs.getString(2)+"</td>");
        out.println("<td>"+rs.getString(3)+"</td>");
        out.println("<td>"+rs.getString(4)+"</td>");
        out.println("<td>"+rs.getString(5)+"</td>");
        out.println("<td><img src='image/"+im+"' height='100' width='100'><br><a href='pdisp.jsp?id="+rs.getInt(1)+"'>AddToCart</a></td>");
        out.println("</tr>");
    }

    out.println("</table>");
} catch(Exception e) {
    out.println(e);
}
%>
</body>
</html>
