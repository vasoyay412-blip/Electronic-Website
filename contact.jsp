<%@ page import="java.sql.*" %>
<%
    String nm=request.getParameter("nm");
    String mob=request.getParameter("mob");
    String unm=request.getParameter("unm");
    String em=request.getParameter("em");

    if(nm != null && mob != null && unm != null && em != null) {
        try {
            Class.forName("com.mysql.jdbc.Driver");  // updated driver
            Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/jspdata", "root", "");
            Statement st = cn.createStatement();
            int i = st.executeUpdate("INSERT INTO Cont(name,mobile,username,email) VALUES('"+nm+"','"+mob+"','"+unm+"','"+em+"')");
            if(i != 0) {
                out.println("<div class='msg success'>✅ Data Inserted Successfully!</div>");
            } else {
                out.println("<div class='msg error'>❌ Data could not be inserted!</div>");
            }
        } catch(Exception e) {
            out.println("<div class='msg error'>Error: "+e+"</div>");
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Electronic E-Commerce</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: #fff;
            min-height: 100vh;
        }

        /* Navbar */
        nav {
            background: rgba(0,0,0,0.4);
            padding: 15px;
            display: flex;
            justify-content: center;
            gap: 25px;
            backdrop-filter: blur(8px);
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        nav a {
            color: #fff;
            text-decoration: none;
            font-weight: bold;
            font-size: 1.1rem;
            padding: 8px 15px;
            border-radius: 25px;
            transition: all 0.3s ease;
        }
        nav a:hover {
            background: #ffeb3b;
            color: #000;
            transform: scale(1.1);
        }

        .form-container {
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(12px);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.4);
            width: 350px;
            margin: 60px auto;
            text-align: center;
        }

        .form-container h2 {
            margin-bottom: 25px;
            font-size: 2rem;
            color: #ffeb3b;
        }

        .form-group {
            margin-bottom: 18px;
            text-align: left;
        }

        .form-group label {
            display: block;
            font-size: 0.95rem;
            margin-bottom: 6px;
            color: #eee;
        }

        .form-group input {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 8px;
            outline: none;
            font-size: 1rem;
        }

        .btn-main {
            margin-top: 15px;
            padding: 12px 20px;
            background: linear-gradient(90deg, #ffeb3b, #ff9800);
            color: #000;
            border: none;
            border-radius: 25px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
            width: 100%;
        }

        .btn-main:hover {
            background: linear-gradient(90deg, #ffa726, #f57c00);
            color: #fff;
            transform: translateY(-2px);
        }

        .msg {
            margin: 15px auto;
            padding: 12px;
            border-radius: 10px;
            font-weight: bold;
            max-width: 350px;
            text-align: center;
        }
        .msg.success {
            background: rgba(76, 175, 80, 0.2);
            color: #c8e6c9;
        }
        .msg.error {
            background: rgba(244, 67, 54, 0.2);
            color: #ffcdd2;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav>
    <a href="index.jsp">Home</a>
    <a href="about.jsp">About</a>
    <a href="contact.jsp">Contact</a>
    <a href="product.jsp">Product</a>
    <a href="Feedback.jsp">Feedback</a>
</nav>

<!-- Register Form -->
<div class="form-container">
    <h2>Contact</h2>
    <form action="contact.jsp" method="POST">
        <div class="form-group">
            <label for="nm">Name</label>
            <input type="text" id="nm" name="nm" required>
        </div>
        <div class="form-group">
            <label for="mob">Mobile</label>
            <input type="text" id="mob" name="mob" required>
        </div>
        <div class="form-group">
            <label for="unm">Username</label>
            <input type="text" id="unm" name="unm" required>
        </div>
        <div class="form-group">
            <label for="em">Email</label>
            <input type="email" id="em" name="em" required>
        </div>
        <button type="submit" class="btn-main">Submit</button>
    </form>
</div>

</body>
</html>
