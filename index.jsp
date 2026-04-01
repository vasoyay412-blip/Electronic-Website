<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Electronic E-Commerce - Homepage</title>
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

        /* Hero Section */
        .hero {
            text-align: center;
            padding: 80px 20px;
        }
        .hero h1 {
            font-size: 3rem;
            margin-bottom: 20px;
        }
        .hero p {
            font-size: 1.2rem;
            color: #eee;
            margin-bottom: 30px;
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
            text-decoration: none;
        }
        .btn-main:hover {
            background: orange;
            color: #fff;
        }

        /* Testimonials */
        .testimonials {
            padding: 60px 20px;
            background: rgba(0,0,0,0.25);
            text-align: center;
        }
        .testimonials h2 {
            font-size: 2rem;
            margin-bottom: 25px;
            color: #ffeb3b;
        }
        .test-list {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px;
        }
        .test-item {
            background: rgba(255,255,255,0.1);
            padding: 20px;
            border-radius: 15px;
            max-width: 300px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.4);
            font-style: italic;
        }

        /* CTA */
        .cta {
            text-align: center;
            padding: 60px 20px;
        }
        .cta h2 {
            font-size: 2rem;
            margin-bottom: 15px;
        }

        /* Footer */
        footer {
            text-align: center;
            padding: 20px;
            background: rgba(0,0,0,0.3);
            margin-top: 40px;
        }
        footer p {
            margin: 5px 0;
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

<!-- Hero Section -->
<div class="hero">
    <h1>Welcome to Electronic E-Commerce 🛒</h1>
    <p>Shop the latest electronics with great offers, secure payments, and fast delivery.</p>
    <a href="product.jsp" class="btn-main">Shop Now</a>
</div>

<!-- Testimonials -->
<div class="testimonials">
    <h2>What Our Customers Say</h2>
    <div class="test-list">
        <div class="test-item">
            "Best online shopping experience! My laptop arrived in just 2 days."  
            <br><b>- Shyam </b>
        </div>
        <div class="test-item">
            "Quality products at great prices. Support team is very helpful!"  
            <br><b>Vishnu</b>
        </div>
        <div class="test-item">
            "I love their quick delivery and easy returns policy."  
            <br><b>Harsh</b>
        </div>
    </div>
</div>

<!-- Call to Action -->
<div class="cta">
    <h2>Ready to Upgrade Your Tech?</h2>
    <p>Shop the best electronics today and enjoy exclusive discounts.</p>
    <a href="product.jsp" class="btn-main">Start Shopping</a>
</div>

<!-- Footer -->
<footer>
    <p>&copy; <%= java.util.Calendar.getInstance().get(java.util.Calendar.YEAR) %> Electronic E-Commerce. All Rights Reserved.</p>
    <p>Follow us: Facebook | Twitter | Instagram</p>
</footer>

</body>
</html>
