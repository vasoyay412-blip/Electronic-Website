<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="links.jsp" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - My JSP Website</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: #fff;
        }
        /* Navbar */
        nav {
            background: rgba(0,0,0,0.3);
            padding: 15px;
            display: flex;
            justify-content: center;
            gap: 25px;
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

        /* Hero section */
        .hero {
            text-align: center;
            padding: 80px 20px;
        }
        .hero h1 {
            font-size: 3rem;
            margin-bottom: 15px;
        }
        .hero p {
            font-size: 1.2rem;
            color: #eee;
            margin-bottom: 25px;
        }
        .btn-main {
            padding: 12px 25px;
            background: yellow;
            color: #000;
            border: none;
            border-radius: 25px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-main:hover {
            background: orange;
            color: #fff;
        }

        /* Product gallery */
        .prod {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            padding: 50px;
        }
        .gal {
            background: rgba(255,255,255,0.1);
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.4);
            text-align: center;
            transition: transform 0.3s;
        }
        .gal:hover {
            transform: translateY(-10px);
        }
        .isize {
            width: 100%;
            height: 200px;
            object-fit: contain;
            border-radius: 10px;
            margin-bottom: 15px;
        }
        .idesc h2 {
            margin: 10px 0;
            color: #ffeb3b;
        }
        .idesc h3 {
            font-weight: normal;
            color: #eee;
            font-size: 1rem;
        }
        .btn {
            padding: 10px 20px;
            background: yellow;
            color: #000;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn:hover {
            background: orange;
            color: #fff;
        }

        /* Footer */
        footer {
            text-align: center;
            padding: 20px;
            background: rgba(0,0,0,0.3);
            margin-top: 40px;
        }
        h1{
            text-align: center;
        }
        form{
            text-align: center;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
<nav>
    <a href="index.jsp">Home</a>
    <a href="about.jsp">About</a>
    <a href="contact.jsp">Contact</a>
    <a href="product.jsp">Products</a>
    <a href="services.jsp">Services</a>
</nav>  
<h1>Enter your Detais</h1>
    <pre>
  <form action="process.jsp" method="POST">
    Enter Your Name<input type="text"  name="A1" id="">

  Enter Your Email <input type="text"  name="em" id="">
  
  Enter Your password <input type="text"  name="password" id="">

<input type="submit" name="submit" value="submit">
  </form>
</pre>
</body>
</html>
