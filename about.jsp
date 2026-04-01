<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About Us - Electronic E-Commerce</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #6a11cb, #2575fc); /* index theme */
            color: #fff;
        }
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
        .about-section {
            padding: 60px 20px;
            text-align: center;
        }
        .about-section h1 {
            font-size: 2.5rem;
            margin-bottom: 20px;
            color: #ffeb3b;
        }
        .about-section p {
            max-width: 850px;
            margin: auto;
            font-size: 1.15rem;
            line-height: 1.8;
            color: #eee;
        }

        /* Gallery section */
        .gallery {
            padding: 50px 20px;
            text-align: center;
        }
        .gallery h2 {
            font-size: 2rem;
            margin-bottom: 30px;
            color: #ffeb3b;
        }
        .gallery-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            max-width: 1000px;
            margin: auto;
        }
        .gallery-card {
            background: rgba(255,255,255,0.1);
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.4);
            transition: transform 0.3s;
        }
        .gallery-card:hover {
            transform: translateY(-10px);
        }
        .gallery-card img {
            width: 63%;
            height: 200px;
            object-fit: cover;
            border-radius: 10px;
            margin-bottom: 15px;
        }
        .gallery-card h3 {
            margin: 10px 0;
            color: #ffeb3b;
        }
        .gallery-card p {
            font-size: 0.95rem;
            color: #ddd;
        }

        /* Pros & Cons */
        .pros-cons {
            padding: 60px 20px;
            max-width: 1100px;
            margin: auto;
        }
        .pros-cons h2 {
            text-align: center;
            color: #ffeb3b;
            margin-bottom: 25px;
            font-size: 2rem;
        }
        .pros-cons-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
        }
        .pros, .cons {
            background: rgba(255,255,255,0.1);
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.4);
        }
        .pros h3, .cons h3 {
            color: #ffeb3b;
            margin-bottom: 15px;
            font-size: 1.4rem;
        }
        .pros ul, .cons ul {
            list-style: none;
            padding: 0;
        }
        .pros li, .cons li {
            margin: 8px 0;
            line-height: 1.6;
        }
        .pros li::before {
            content: "✔ ";
            color: lightgreen;
            font-weight: bold;
        }
        .cons li::before {
            content: "✘ ";
            color: #ff6666;
            font-weight: bold;
        }

        footer {
            text-align: center;
            padding: 20px;
            background: rgba(0,0,0,0.3);
            margin-top: 40px;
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

<!-- About Section -->
<div class="about-section">
    <h1>About Us</h1>
    <p>
        Welcome to <strong>Electronic E-Commerce</strong> 🛒✨  
        We specialize in providing a modern online shopping experience powered by JSP technology.  
        Our platform ensures fast, secure, and user-friendly transactions, making e-commerce simple for both buyers and sellers.
    </p>
    <p>
        This project demonstrates how JSP can create powerful e-commerce websites with **dynamic product management, secure payments, and real-time updates**.  
        We aim to give customers convenience and businesses the tools they need to succeed online.
    </p>
</div>

<!-- Gallery Section -->
<div class="gallery">
    <h2>Our Key Features</h2>
    <div class="gallery-grid">
        <div class="gallery-card">
            <img src="image/9.jpEG" alt="Wide Product Range" height="250 px" width="100px">
            <h3>Wide Product Range</h3>
            <p>From electronics to daily essentials, our platform supports a variety of categories for easy shopping.</p>
        </div>
        <div class="gallery-card">
            <img src="image/6.jpeG" alt="Secure Transactions">
            <h3>Secure Transactions</h3>
            <p>SSL encryption and safe payment gateways ensure smooth and safe online payments.</p>
        </div>
        <div class="gallery-card">
            <img src="image/7.jpeG" alt="Fast Shipping">
            <h3>Fast Shipping</h3>
            <p>We partner with trusted logistics providers to ensure your orders reach on time.</p>
        </div>
        <div class="gallery-card">
            <img src="image/8.jpg" alt="Customer Support">
            <h3>Customer Support</h3>
            <p>Our dedicated support team assists customers to provide a seamless shopping experience.</p>
        </div>
    </div>
</div>

<!-- Pros & Cons Section -->
<div class="pros-cons">
    <h2>Advantages & Disadvantages</h2>
    <div class="pros-cons-container">
        <div class="pros">
            <h3>Advantages</h3>
            <ul>
                <li>Convenient shopping from anywhere, anytime.</li>
                <li>Wide selection of products with detailed descriptions.</li>
                <li>Secure transactions with multiple payment options.</li>
                <li>Easy integration of inventory and order management.</li>
                <li>Cost-effective for businesses compared to physical stores.</li>
            </ul>
        </div>
        <div class="cons">
            <h3>Disadvantages</h3>
            <ul>
                <li>Requires a stable internet connection.</li>
                <li>No physical inspection before purchase.</li>
                <li>Possibility of delivery delays in some regions.</li>
                <li>Risk of online fraud if not handled properly.</li>
                <li>Customer service depends on digital communication.</li>
            </ul>
        </div>
    </div>
</div>

<footer>
    <p>&copy; <%= java.util.Calendar.getInstance().get(java.util.Calendar.YEAR) %> Electronic E-Commerce. All Rights Reserved.</p>
</footer>

</body>
</html>
