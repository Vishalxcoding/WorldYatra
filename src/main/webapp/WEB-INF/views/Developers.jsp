<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<jsp:include page="common/General_header.jsp" />
<div class="row main mx-4">
<div class="col-sm-7">

  <div class="developer-section w-100 h-100 d-flex flex-column justify-content-center p-4"
       style="background-color:white; min-height:300px;">

    <h2 class="text-center text-dark mb-4 fw-bold" style="font-size: 2rem; letter-spacing: 1px;">
      Developer
    </h2>

    <p class="h6 text-secondary" style="font-size: 1rem; line-height: 1.8; text-align: justify;">
  Hello! I'm <strong>Vishal</strong>, a passionate web developer and a final-year B.Tech student (4th year) with a keen interest in building user-friendly, scalable web applications. I developed <strong>WorldYatra.com</strong> as a project to explore and deliver a complete online travel booking experience.
</p>

<p class="h6 text-secondary fw-bold mb-1" style="font-size: 1rem;">Technologies Used:</p>
<ul class="text-secondary" style="line-height: 1.8; font-size: 1rem;">
  <li>Java (JSP & Servlet)</li>
  <li>Spring MVC (Backend)</li>
  <li>MySQL (Database)</li>
  <li>Bootstrap 5 (UI/UX Design)</li>
  <li>HTML, CSS, JavaScript (Frontend)</li>
  <li>JSTL, JDBC (for DB connectivity)</li>
</ul>

<p class="h6 text-secondary fw-bold mb-1" style="font-size: 1rem;">Website Modules:</p>
<ul class="text-secondary" style="line-height: 1.8; font-size: 1rem;">
  <li>User Panel -Browse & Book Packages</li>
  <li>Admin Panel -Manage Packages, Enquiries & Users</li>
  <li>Authentication System Login, Registration, Password Reset</li>
  <li>Contact & About Us pages</li>
</ul>

<p class="h6 text-secondary" style="font-size: 1rem; line-height: 1.8; text-align: justify;">
  This project reflects my skills in full-stack development, responsive design, and clean coding. I'm constantly learning and excited to create more impactful web solutions in the future.
</p>

  </div>


</div>

<div class="col-sm-5">
  <div class="w-100 h-100">	
    <img src="resources/images/devl.jpg" alt="Developer Image"
         class="img-fluid rounded"
         style="width: 100%; height: 100%; object-fit: cover; min-height: 400px;">
  </div>
</div></div>

<jsp:include page="common/General_footer.jsp" />


</body>
</html>