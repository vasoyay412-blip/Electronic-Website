<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Feedback</title>
    <style>
        /* Modern Background */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #00f2fe 0%, #4facfe 100%);
            margin: 0;
            padding: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* Attractive Navbar */
        nav {
            background: rgba(0, 0, 255, 0.8);
            padding: 15px;
            display: flex;
            justify-content: center;
            gap: 20px;
            backdrop-filter: blur(10px);
            position: sticky;
            top: 15px;
            z-index: 1000;
            border-radius: 50px;
            width: 80%;
            margin-top: 20px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.2);
        }

        nav a {
            color: #fff;
            text-decoration: none;
            font-weight: bold;
            font-size: 1rem;
            padding: 10px 20px;
            border-radius: 25px;
            transition: all 0.4s ease;
        }

        nav a:hover {
            background: #ffeb3b;
            color: #000;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(255, 235, 59, 0.4);
        }

        /* Feedback Card Container */
        .feedback-container {
            background: rgba(255, 255, 255, 0.9);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 450px;
            margin: 50px auto;
            text-align: center;
        }

        h1 {
            color: #2c3e50;
            font-size: 2rem;
            margin-bottom: 30px;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.1);
        }

        /* Form Styling */
        form {
            display: flex;
            flex-direction: column;
            align-items: stretch;
            text-align: left;
        }

        label {
            font-weight: bold;
            color: #34495e;
            margin-bottom: 8px;
            margin-left: 5px;
        }

        input[type="text"], 
        input[type="email"] {
            padding: 12px 15px;
            margin-bottom: 20px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
            outline: none;
        }

        input[type="text"]:focus, 
        input[type="email"]:focus {
            border-color: #4facfe;
            box-shadow: 0 0 8px rgba(79, 172, 254, 0.3);
        }

        /* Submit Button Styling */
        input[type="submit"] {
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            color: white;
            border: none;
            padding: 15px;
            font-size: 1.2rem;
            font-weight: bold;
            border-radius: 10px;
            cursor: pointer;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            margin-top: 10px;
        }

        input[type="submit"]:hover {
            transform: scale(1.03);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
        }

        input[type="submit"]:active {
            transform: scale(0.98);
        }

        ::placeholder {
            color: #bdc3c7;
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

    <div class="feedback-container">
        <h1>Feedback</h1>
        <form action="Feedbackprocess.jsp" method="post">
            <label for="fnm">Customer Name:</label>
            <input type="text" id="fnm" name="nm" placeholder="Enter your full name" required>

            <label for="email">Email Address:</label>
            <input type="email" id="email" name="email" placeholder="Enter your email" required>

            <label for="mob">Mobile Number:</label>
            <input type="text" id="mob" name="mob" placeholder="Enter your mobile number" required>
            
            <label for="Suggestion">Suggestion:</label>
            <input type="text" id="Suggestion" name="sugg" placeholder="Write your suggestion here..." required>
            
            <input type="submit" name="submit" value="Submit Feedback">
        </form>
    </div>

</body>
</html>