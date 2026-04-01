<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<html>
<head>
    <title>Confirm Your Order</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #74ebd5 0%, #9face6 100%);
            padding: 40px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }
        .form-container {
            background-color: #fff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0px 10px 30px rgba(0,0,0,0.2);
            width: 400px;
        }
        h1 {
            text-align: center;
            background-color: #2c3e50;
            color: #ecf0f1;
            padding: 10px;
            border-radius: 10px;
            font-size: 24px;
            margin-bottom: 25px;
        }
        .product-info {
            background: #f9f9f9;
            padding: 15px;
            border-left: 5px solid #27ae60;
            margin-bottom: 20px;
            border-radius: 5px;
        }
        .product-info p {
            margin: 5px 0;
            font-weight: bold;
            color: #333;
        }
        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
            color: #2c3e50;
        }
        input[type="text"], input[type="email"], input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-top: 5px;
            border: 1px solid #ddd;
            border-radius: 8px;
            box-sizing: border-box; /* padding થી બોક્સ મોટું ન થાય તે માટે */
            background-color: #f1f9ff;
        }
        input[type="submit"] {
            width: 100%;
            background-color: #27ae60;
            color: white;
            padding: 15px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 18px;
            font-weight: bold;
            margin-top: 25px;
            transition: 0.3s;
        }
        input[type="submit"]:hover {
            background-color: #219150;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<div class="form-container">
<%
try {
    int pid = Integer.parseInt(request.getParameter("id"));
    String pname="", cate="", pprice="";

    Class.forName("com.mysql.jdbc.Driver");
    Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/jspdata","root","");    
    Statement st = cn.createStatement();
    ResultSet rs = st.executeQuery("select * from prod where id="+pid);

    if(rs.next()) {
        pname = rs.getString(2);
        cate = rs.getString(3); // તમારી ક્વેરી મુજબ ઇન્ડેક્સ ચેક કરી લેજો
        pprice = rs.getString(4);
%>
    <h1>Confirm Details</h1>
    
    <div class="product-info">
        <p>Product: <%= pname %></p>
        <p>Category: <%= cate %></p>
        <p style="color: #e74c3c;">Price: ₹<%= pprice %></p>
    </div>

    <form action="cartpro.jsp" method="post">
        <input type="hidden" name="pname" value="<%= pname %>">
        <input type="hidden" name="cate" value="<%= cate %>">
        <input type="hidden" name="pprice" value="<%= pprice %>">

        <label>Your Name</label>
        <input type="text" name="name" placeholder="Enter full name" required>

        <label>Email Address</label>
        <input type="email" name="email" placeholder="example@mail.com" required>

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter password" required>

        <input type="submit" name="submit" value="Confirm Order">
    </form>
<%
    }
    cn.close();
} catch(Exception e) {
    out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
}
%>
</div>

</body>
</html>