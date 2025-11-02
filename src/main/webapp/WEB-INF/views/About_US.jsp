<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Change Password - Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f0f2f5;
        }
    </style>
</head>
<body>
<jsp:include page="common/General_header.jsp" />
<div class="container-fluid">
  

  <div class="row g-0" style="height:500px; box-shadow: 0 2px 4px rgba(0,0,0,0.2); border-radius:0 20px 20px 0;"> <!-- g-0 removes column spacing -->

    <!-- Image Column -->
    <div class="col-sm-6" style="height:500px;">
      <img src="resources/images/Work_4.jpg"
           style="height:100%; width:100%; object-fit:cover; border-radius:20px 0 0 20px;"
           alt="About_pic"/>
    </div>


<div class="col-sm-6">
  <div class="about-us-section w-100 h-100 d-flex flex-column justify-content-center p-4"
       style="background-color:white; min-height:500px;">

    <h2 class="text-center text-dark mb-4 fw-bold" style="font-size: 2rem; letter-spacing: 1px;">
      About Us
    </h2>  

    <p class="h6 text-secondary" style="font-size: 1rem; line-height: 1.8; text-align: justify;">
      At WorldYatra.com, we believe travel is not just about destinations—it's about the experiences that shape your journey. Founded with a passion for exploration and cultural discovery, our platform offers carefully curated travel packages that blend comfort, adventure, and authenticity.
      <br><br>
      Whether you're seeking spiritual peace, scenic escapes, or cultural immersion, WorldYatra.com is your trusted companion. We specialize in personalized travel experiences across India—from the holy banks of Varanasi to the serene hills of Himachal.
      <br><br>
      With a commitment to quality, transparency, and 24/7 support, we make every yatra a memory worth cherishing. Let’s turn your travel dreams into unforgettable journeys.
    </p>

  </div>
</div>

  </div>
  </div>

  <jsp:include page="common/General_footer.jsp" />

</body>
</html>
