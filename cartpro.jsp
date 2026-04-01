<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Order Success</title>
    <style>
        body {
            background-color: aquamarine; /* તમારી પસંદગીનો કલર */
            font-family: Arial, sans-serif;
            text-align: center;
            padding-top: 100px;
        }
        .message-card {
            background: white;
            display: inline-block;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.1);
        }
        h1 { color: #2ecc71; font-size: 30px; }
        p { color: #34495e; font-size: 18px; }
        .btn-home {
            display: inline-block;
            margin-top: 20px;
            background-color: #3498db;
            color: white;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }
        .btn-home:hover { background-color: #2980b9; }
    </style>
</head>
<body>

<div class="message-card">
<%
String pname=request.getParameter("pname");
String cate=request.getParameter("cate");
String price=request.getParameter("pprice");
String name=request.getParameter("name");
String email=request.getParameter("email");
String password=request.getParameter("password");

try {
    Class.forName("com.mysql.jdbc.Driver");
    Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/jspdata","root","");   

    // PreparedStatement વાપરવું હિતાવહ છે જેથી એરર ન આવે
    String sql = "INSERT INTO cart(pname, cate, pprice, Name, email, password) VALUES (?, ?, ?, ?, ?, ?)";
    PreparedStatement ps = cn.prepareStatement(sql);
    ps.setString(1, pname);
    ps.setString(2, cate);
    ps.setString(3, price);
    ps.setString(4, name);
    ps.setString(5, email);
    ps.setString(6, password);

    int i = ps.executeUpdate();

    if(i > 0) {
        // અહીં રિડાયરેક્ટ કરવાને બદલે મેસેજ બતાવો
        out.println("<h1>✔ Your order has been placed successfully!</h1>");
        out.println("<p>Thank you for shopping with us.</p>");
        out.println("<p>Your parcel will be dispatched shortly.</p>");
    }
    cn.close();
} catch(Exception e) {
    out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
}
%>
    <hr>
    <a href="index.jsp" class="btn-home">Go to Home Page</a>
    <br><br>
    <a href="product.jsp" style="color: #7f8c8d; text-decoration: none;">Click here to continue shopping...</a>
</div>

</body>
</html>