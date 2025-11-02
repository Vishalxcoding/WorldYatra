<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Footer</title>
    <style>
        .nav-links {
            list-style: none;
            padding: 0;
        }

        .nav-links li {
            margin-bottom: 6px;
        }

        .nav-links a {
            text-decoration: none;
            color: white;
            transition: color 0.3s;
        }

        .nav-links a:hover {
            color: #ffcc00;
            cursor: pointer;
        }

        body {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
    </style>
</head>

<body>

<!-- Footer Content Starts -->
<footer style="background-color: black; color: white;">
    <div class="container-fluid py-5">
        <div class="row text-light">
            <div class="col-md-4 mb-4">
                <h2 class="text-warning fw-bold mb-3" style="font-size: 28px;">WorldYatra.com</h2>
                <p style="font-size:16px; line-height:1.8;">WorldYatra.com is a travel company in India that offers a wide range of domestic and international holiday packages. Established in 2025, the company aims to provide a pleasant and affordable travel experience to all types of travelers!</p>
            </div>

            <div class="col-md-2 mb-4">
                <h5 class="text-warning fw-bold mb-3">Quick Links</h5>
                <ul class="nav-links">
                    <li><a href="home">Home</a></li>
                    <li><a href="About_US">About Us</a></li>
                    <li><a href="Developer">Developer</a></li>
                    
                    <li><a href="login">Login</a></li>
                    <li><a href="Contact_Us">Contact Us</a></li>
                    <li><a href="Blogs">Read Blogs</a></li>
                </ul>
            </div>

            <div class="col-md-2 mb-4">
    <h5 class="text-warning fw-bold mb-3">Follow Us</h5>
    <ul class="list-unstyled">
        <li class="mb-2 ">
            <a href="#" class="text-decoration-none text-light">
                <i class="bi bi-facebook me-2 text-primary"></i>Facebook
            </a>
        </li>
        <li class="mb-2">
            <a href="#" class="text-decoration-none text-light">
                <i class="bi bi-instagram me-2 text-danger"></i>Instagram
            </a>
        </li>
        <li class="mb-2">
            <a href="#" class="text-decoration-none text-light">
                <i class="bi bi-twitter-x me-2 text-info"></i>Twitter
            </a>
        </li>
        <li class="mb-2">
            <a href="#" class="text-decoration-none text-light">
                <i class="bi bi-youtube me-2 text-danger"></i>YouTube
            </a>
        </li>
        <li>
            <a href="#" class="text-decoration-none text-light">
                <i class="bi bi-whatsapp me-2 text-success"></i>WhatsApp
            </a>
        </li>
    </ul>
</div>

            <div class="col-md-4 mb-4">
                <h5 class="text-warning fw-bold mb-3">Contact</h5>
                <p>
                    <strong>Company Name:</strong> WorldYatra.Com<br>
                    <strong>Mobile:</strong> +91 9997366387<br>
                    <strong>Address:</strong> Sitapur, ChitraKoot, UP<br>
                    <strong>Email:</strong> worldyatra@gmail.com<br>
                    <strong>Website:</strong> www.worldyatra.com
                </p>
            </div>
        </div>
    </div>

    <div class="text-center py-3 bg-dark text-color-light " style="font-size: 14px;">
       Copyright  &copy; 2025 to <a href="Developer" style="color:#ffcc00; text-decoration:none;">Vishal</a>. All Rights Reserved.
    </div>
</footer>
<!-- Footer Content Ends -->

</body>
</html>
