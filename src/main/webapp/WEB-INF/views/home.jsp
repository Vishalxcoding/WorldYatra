<%@page import="java.sql.ResultSet"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <title>WorldYatra !</title>
    <jsp:include page="common/mylinks.jsp"></jsp:include>
    
    <style>
    body{
    	overflow-x:hidden;
    }
        .carousel-item img {
            height: 600px;
            object-fit: cover;
        }
        
         .enq-btn {
        position: fixed;
        top: 50%;
        left: 0;
       
        z-index: 1050;
        background-color: orange;
        color: white;
        border: none;
        padding: 10px 15px;
        border-radius: 0 10px 10px 0;
        cursor: pointer;
        font-weight: bold; }
        
        .card-item {
  width: 100%;
  max-width: 400px;
  margin: auto;
  border-radius: 15px;
  overflow: hidden;
  background-color: white;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
  position: relative;
}

.card-image img {
  width: 100%;
  height: 220px;
  display: block;
}

.color-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(2, 67, 57, 0.3);
}

.card-content {
  padding: 20px;
  position: relative;
}

.Pack-button {
  background: orange;
  color: #fff;
  display: inline-block;
  font-size: 14px;
}

.card-content h3 {
  font-size: 20px;
  margin-top: 10px;
  color: #333;
}

.card-content h3 a {
  text-decoration: none;
  color: inherit;
}

.card-content h4 {
  margin-top: 10px;
  font-weight: bold;
}

.itnry {
  display: flex;
  gap: 10px;
  list-style: none;
  padding: 0;
  
  margin-top: 10px;
}

.itnry li {
  text-align: center;
  flex: 1;
  font-size:17px;
}

.entry-meta {
  margin-top: 15px;
}

.theme {
  color: #029e9d;
}

.booking-btn {
  display: flex;
  gap: 10px;
  margin-top: 10px;
}

.nir-btn,
.nir-btn-black {
  text-decoration: none;
  padding: 8px 15px;
  border-radius: 4px;
  display: inline-block;
  font-size: 14px;
}

.nir-btn {
  background-color: #029e9d;
  color: white;
}

.nir-btn-black {
  background-color: #333;
  color: white;
}
        
        h5{
        color: black !important;
        }
        .carousel-caption {
            background-color: rgba(0, 0, 0, 0.5);
            padding: 15px;
            border-radius: 10px;
        }
        .Catagories-heading{
        justify-content:center !important;
        align-items:center !important;
        display: flex;
        
        }
        ::-webkit-scrollbar {
    width: 6px;
  }

  ::-webkit-scrollbar-thumb {
    background-color: #ccc;
    border-radius: 10px;
  }
  
    marquee span {
        padding-right: 30px;
        font-weight: 500;
    }
    marquee img {
        vertical-align: middle;
        margin-left: 10px;
    }
    
    </style>
</head>

<body>
    <jsp:include page="common/General_header.jsp"></jsp:include>
    <!-- Notification start -->
    <div id="main" class="fix">
<div class="row align-items-center py-2"  style="background: linear-gradient(to right, #dc3545, #f8d7da); border-radius: 8px; box-shadow: 0 2px 6px rgba(0,0,0,0.2);">
    <div class="col-sm-2 text-light fw-bold d-flex justify-content-center align-items-center" style="font-size: 1.1rem;">
        🔔 Important Info:
    </div>
    <div class="col-sm-10">
        <marquee direction="left" onmouseover="this.stop()" onmouseout="this.start()" style="font-size: 1rem; color: #212529;">
            <%
                if (request.getAttribute("notify") != null) {
                    ResultSet rs = (ResultSet) request.getAttribute("notify");
                    int count = 0;
                    while (rs.next() && count < 5) {  // Show only latest 5
                        String msg = rs.getString("notification");
            %>
                        <span class="me-4"><%= msg %></span>
            <%
                        count++;
                    }
                }
            %>
            </marquee></div></div>
               <button type="button" class="enq-btn btn-primary" data-bs-toggle="modal" data-bs-target="#enquiryModal">
        Enquiry
    </button>
    <!-- Slider Start  -->

    <div class="slider-row  w-100">
   
        <div id="worldYatraSlider" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-indicators">
                <button type="button" data-bs-target="#worldYatraSlider" data-bs-slide-to="0" class="active"></button>
                <button type="button" data-bs-target="#worldYatraSlider" data-bs-slide-to="1"></button>
                <button type="button" data-bs-target="#worldYatraSlider" data-bs-slide-to="2"></button>
            </div>
            <!-- - Add Slide from here 8lines  -->

            <div class="carousel-inner">
                <div class="carousel-item active">
    <img src="resources/images/hnmn.jpg" style="object-fit: cover; width:100%; 	" class="d-block w-200  " alt="Slide 1">
    <div class="carousel-caption d-flex flex-column justify-content-center align-items-center h-500 mb-5">
        <h1 class="display-2 fw-bold text-shadow">Explore Beautiful Destinations</h1>
        <p class="lead mb-4 text-shadow">Let’s discover the world together</p>
        <div class="d-flex gap-3">
            <a href="#package-details" class="btn btn-warning btn-lg px-4">Explore Packages</a>
            <a href="Blogs" class="btn btn-outline-light btn-lg px-4">Read Blogs</a>
        </div>
    </div>
</div>                <div class="carousel-item">
                    <img src="resources/images/sldr1.jpg" class="d-block w-100" alt="Slide 2">
                    <div class="carousel-caption d-none d-md-block">
                        <h5>Adventure Awaits</h5>
                        <p>Your journey begins here</p>
                    </div>
                </div>
                <div class="carousel-item">
                    <img src="resources/images/sld2.jpg" class="d-block w-100" alt="Slide 3">
                    <div class="carousel-caption d-none d-md-block">
                        <h5>Relax by the Water</h5>
                        <p>Peaceful moments, perfect memories</p>
                    </div>
                </div>
            </div>

            <button class="carousel-control-prev" type="button" data-bs-target="#worldYatraSlider" data-bs-slide="prev">
                <span class="carousel-control-prev-icon"></span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#worldYatraSlider" data-bs-slide="next">
                <span class="carousel-control-next-icon"></span>
            </button>
        </div>
        

    </div>
    
    <!-- Top Destinations Section -->
<div class="container my-5">
  <div class="text-center mb-4">
    
    <h2 class="fw-bold">
      Explore <span class="text-warning">Top Destinations</span>
    </h2>
    <p class="text-muted">
      Embark on a journey to uncover the world's most captivating destinations, where adventure and wonder await at every turn.
    </p>
  </div>

  <div class="row row-cols-1 row-cols-sm-2 row-cols-md-4 g-4">
    <!-- Card 1: Thailand -->
    <div class="col">
      <div class="card h-100 border-0 shadow-sm">
        <img src="<c:url value='/resources/images/thailand-d1.webp'/>" class="card-img-top rounded-top" alt="Thailand">
        <div class="card-body text-center text-white rounded-bottom bg-warning" style="background-color: ;">
          <h5 class="card-title fw-bold mb-1">Thailand</h5>
          <p class="mb-0">Country in Asia</p>
        </div>
      </div>
    </div>

    <!-- Card 2: Dubai -->
    <div class="col">
      <div class="card h-100 border-0 shadow-sm">
        <img src="<c:url value='/resources/images/dubai.webp'/>" class="card-img-top rounded-top" alt="Dubai">
        <div class="card-body text-center text-white rounded-bottom bg-warning" style="background-color: ;">
          <h5 class="card-title fw-bold mb-1">Dubai</h5>
          <p class="mb-0">United Arab Emirates</p>
        </div>
      </div>
    </div>

    <!-- Card 3: Singapore -->
    <div class="col">
      <div class="card h-100 border-0 shadow-sm">
        <img src="<c:url value='/resources/images/singapore.webp'/>" class="card-img-top rounded-top" alt="Singapore">
        <div class="card-body text-center text-white rounded-bottom bg-warning" >
          <h5 class="card-title fw-bold mb-1">Singapore</h5>
          <p class="mb-0">Country in Asia</p>
        </div>
      </div>
    </div>

    <!-- Card 4: Maldives -->
    <div class="col">
      <div class="card h-100 border-0 shadow-sm">
        <img src="<c:url value='/resources/images/maldives.webp'/>" class="card-img-top rounded-top" alt="Maldives">
        <div class="card-body text-center text-white rounded-bottom bg-warning" style="">
          <h5 class="card-title fw-bold mb-1">Maldives</h5>
          <p class="mb-0">South Asia</p>
        </div>
      </div>
    </div>
  </div>
</div>
    
    <div class="package-details text-center" id="package-details"><h2 class="text-dark center pt-3">Our Trending Packages</h2></div>
    <!--Cards Container -->
    <div class="container my-5">
  <div class="row g-4">

    <!-- Card-1 -->
    <div class="col-md-4">
      <div class="card-item box-shadow rounded bg-white">
        <div class="card-image position-relative">
          <img src="<c:url value='/resources/images/family-trip.avif'/>" alt="Beach Holidays" class="img-fluid rounded-top">
          <div class="color-overlay"></div>
        </div>
        <div class="card-content p-3 pt-4 position-relative">
          <div class="Pack-button bg-theme white px-3 py-2 rounded">
            <div class="entry-author">
              <i class="bi bi-umbrella" aria-hidden="true"></i>
              <span class="fw-bold">Family Package</span>
            </div>
            
          </div><br>
          <div>
          <h3 class="mb-1 text-size">Unforgettable Family Adventures</h3></div>
          <p>Enjoy stress-free holidays with your loved ones! Packed with activities, comfort stays, and unforgettable memories for every generation.</p>
          <h4 style="color: #029e9d;">Includes</h4>
          <ul class="itnry">
            <li><i class="bi bi-car-front"></i><p>Transfers</p></li>
            <li><i class="bi bi-building"></i><p>Hotels</p></li>
             <li> <i class="bi bi-fork-knife"></i><p>Meals</p></li>
          </ul>
          <div class="entry-meta">
            <p class="mb-0"><span class="theme fw-bold fs-5">Just ₹2,999</span> | Per person</p>
          </div>
          <div class="booking-btn mt-2">
  <a href="login" class="nir-btn-black w-100 d-block text-center">
    <i class="fa fa-lock"></i> Login to Explore
  </a>
</div>

        </div>
      </div>
    </div>
    <!-- Card-1 end -->
    <div class="col-md-4">
      <div class="card-item box-shadow rounded bg-white">
        <div class="card-image position-relative">
          <img src="<c:url value='/resources/images/holy.avif'/>" alt="Beach Holidays" class="img-fluid rounded-top">
          <div class="color-overlay"></div>
        </div>
        <div class="card-content p-3 pt-4 position-relative">
          <div class="Pack-button bg-theme white px-3 py-2 rounded">
            <div class="entry-author">
              <i class="fa fa-umbrella-beach" aria-hidden="true"></i>
              <span class="fw-bold">Holistic Tour</span>
            </div>
          </div>
          <h3 class="mb-1 text-size">Rejuvenate Your Mind & Soul</h3>
<p>Experience inner peace through yoga, meditation, and nature healing in serene and soulful places.</p>

          <h4 style="color: #029e9d;">Includes</h4>
          <ul class="itnry">
            <li><i class="bi bi-car-front"></i> <p>Transfers</p></li>
            <li><i class="bi bi-building"></i> <p>Hotels</p></li>
             <li> <i class="bi bi-fork-knife"></i><p>Meals</p></li>
          </ul>
          <div class="entry-meta">
            <p class="mb-0"><span class="theme fw-bold fs-5">Just ₹2,999</span> | Per person</p>
          </div>
          <div class="booking-btn mt-2">
  <a href="login" class="nir-btn-black w-100 d-block text-center">
    <i class="fa fa-lock"></i> Login to Explore
  </a>
          </div>
        </div>
      </div>
    </div>
    <!-- Card-2-end -->
    <div class="col-md-4">
      <div class="card-item box-shadow rounded bg-white">
        <div class="card-image position-relative">
          <img src="<c:url value='/resources/images/destination-4.jpg'/>" alt="Beach Holidays" class="img-fluid rounded-top">
          <div class="color-overlay"></div>
        </div>
        <div class="card-content p-3 pt-4 position-relative">
          <div class="Pack-button bg-theme white px-3 py-2 rounded">
            <div class="entry-author">
              <i class="fa fa-umbrella-beach" aria-hidden="true"></i>
              <span class="fw-bold">Destination Wedding</span>
            </div>
          </div>
          <h3 class="mb-1 text-size">Say “I Do” in Style</h3>
<p>Plan your dream wedding in exotic locations with perfect décor, luxury stays, and full event support.</p>

          <h4 style="color: #029e9d;">Includes</h4>
          <ul class="itnry">
            <li><i class="bi bi-car-front"></i> <p>Transfers</p></li>
            <li><i class="bi bi-building"></i> <p>Hotels</p></li>
             <li> <i class="bi bi-fork-knife"></i><p>Meals</p></li>
          </ul>
          <div class="entry-meta">
            <p class="mb-0"><span class="theme fw-bold fs-5">Just ₹2,999</span> | Per person</p>
          </div>
          <div class="booking-btn mt-2">
  <a href="login" class="nir-btn-black w-100 d-block text-center">
    <i class="fa fa-lock"></i> Login to Explore
  </a>
          </div>
        </div>
      </div>
    </div>
    <!-- Card-3-end -->
        <!-- Card-4 -->
    <div class="col-md-4">
      <div class="card-item box-shadow rounded bg-white">
        <div class="card-image position-relative">
          <img src="<c:url value='/resources/images/hnmn.jpg'/>" alt="Beach Holidays" class="img-fluid rounded-top">
          <div class="color-overlay"></div>
        </div>
        <div class="card-content p-3 pt-4 position-relative">
          <div class="Pack-button bg-warning white px-3 py-2 rounded">
            <div class="entry-author">
              <i class="fa fa-umbrella-beach" aria-hidden="true"></i>
              <span class="fw-bold">HoneyMoon Package</span>
            </div>
          </div>
          <h3 class="mb-1 text-size">Romantic Escapes for Two</h3>
<p>Celebrate your love in dreamy destinations with candlelight dinners, private stays, and scenic beauty.</p>

          <h4 style="color: #029e9d;">Includes</h4>
          <ul class="itnry">
            <li><i class="bi bi-car-front"></i> <p>Transfers</p></li>
            <li><i class="bi bi-building"></i> <p>Hotels</p></li>
             <li> <i class="bi bi-fork-knife"></i><p>Meals</p></li>
          </ul>
          <div class="entry-meta">
            <p class="mb-0"><span class="theme fw-bold fs-5">Just ₹2,999</span> | Per person</p>
          </div>
          <div class="booking-btn mt-2">
  <a href="login" class="nir-btn-black w-100 d-block text-center">
    <i class="fa fa-lock"></i> Login to Explore
  </a>          </div>
        </div>
      </div>
    </div>
    <!-- Card-4 end -->
    <div class="col-md-4">
      <div class="card-item box-shadow rounded bg-white">
        <div class="card-image position-relative">
          <img src="<c:url value='/resources/images/beach-2.avif'/>" alt="Beach Holidays" class="img-fluid rounded-top">
          <div class="color-overlay"></div>
        </div>
        <div class="card-content p-3 pt-4 position-relative">
          <div class="Pack-button bg-theme white px-3 py-2 rounded">
            <div class="entry-author">
              <i class="bi bi-umbrella" aria-hidden="true"></i>
              <span class="fw-bold">Beach Holidays</span>
            </div>
          </div>
          <h3 class="mb-1 text-size">Sun, Sand & Serenity</h3>
<p>Relax on golden beaches, enjoy tropical breezes, and soak in the perfect coastal escape for pure bliss.</p>

          <h4 style="color: #029e9d;">Includes</h4>
          <ul class="itnry">
            <li><i class="bi bi-car-front"></i> <p>Transfers</p></li>
            <li><i class="bi bi-building"></i> <p>Hotels</p></li>
             <li> <i class="bi bi-fork-knife"></i><p>Meals</p></li>
          </ul>
          <div class="entry-meta">
            <p class="mb-0"><span class="theme fw-bold fs-5">Just ₹2,999</span> | Per person</p>
          </div>
          <div class="booking-btn mt-2">
  <a href="login" class="nir-btn-black w-100 d-block text-center">
    <i class="fa fa-lock"></i> Login to Explore
  </a>          </div>
        </div>
      </div>
    </div>
    <!-- Card-5-end -->
    <div class="col-md-4">
      <div class="card-item box-shadow rounded bg-white">
        <div class="card-image position-relative">
          <img src="<c:url value='/resources/images/honeymoon-2.avif'/>" alt="Beach Holidays" class="img-fluid rounded-top">
          <div class="color-overlay"></div>
        </div>
        <div class="card-content p-3 pt-4 position-relative">
          <div class="Pack-button bg-theme white px-3 py-2 rounded">
            <div class="entry-author">
              <i class="fa fa-umbrella-beach" aria-hidden="true"></i>
              <span class="fw-bold">Mountains View</span>
            </div>
          </div>
         <h3 class="mb-1 text-size">Explore the Heights</h3>
<p>Trek to scenic views, breathe fresh mountain air, and unwind with adventure and calm all in one.</p>

          <h4 style="color: #029e9d;">Includes</h4>
          <ul class="itnry">
            <li><i class="bi bi-car-front"></i> <p>Transfers</p></li>
            <li><i class="bi bi-building"></i> <p>Hotels</p></li>
             <li> <i class="bi bi-fork-knife"></i><p>Meals</p></li>
          </ul>
          <div class="entry-meta">
            <p class="mb-0"><span class="theme fw-bold fs-5">Just ₹2,999</span> | Per person</p>
          </div>
          <div class="booking-btn mt-2">
  <a href="login" class="nir-btn-black w-100 d-block text-center">
    <i class="fa fa-lock"></i> Login to Explore
  </a>          </div>
        </div>
      </div>
    </div>
    
    <!-- Card-6-end -->
     <div class="col-md-4">
      <div class="card-item box-shadow rounded bg-white">
        <div class="card-image position-relative">
          <img src="<c:url value='/resources/images/waterfall.avif'/>" alt="Beach Holidays" class="img-fluid rounded-top">
          <div class="color-overlay"></div>
        </div>
        <div class="card-content p-3 pt-4 position-relative">
          <div class="Pack-button bg-theme white px-3 py-2 rounded">
            <div class="entry-author">
              <i class="fa fa-umbrella-beach" aria-hidden="true"></i>
              <span class="fw-bold">Waterfall</span>
            </div>
          </div>
          <h3 class="mb-1 text-size">Chase the Hidden Falls</h3>
<p>Witness nature’s thunderous beauty with lush trails, fresh mist, and breathtaking waterfall landscapes.</p>

          <h4 style="color: #029e9d;">Includes</h4>
          <ul class="itnry">
            <li><i class="bi bi-car-front"></i> <p>Transfers</p></li>
            <li><i class="bi bi-building"></i> <p>Hotels</p></li>
             <li> <i class="bi bi-fork-knife"></i><p>Meals</p></li>
          </ul>
          <div class="entry-meta">
            <p class="mb-0"><span class="theme fw-bold fs-5">Just ₹2,999</span> | Per person</p>
          </div>
          <div class="booking-btn mt-2">
  <a href="login" class="nir-btn-black w-100 d-block text-center">
    <i class="fa fa-lock"></i> Login to Explore
  </a>          </div>
        </div>
      </div>
    </div>
    <!--Cards 7 End  -->
<div class="col-md-4">
      <div class="card-item box-shadow rounded bg-white">
        <div class="card-image position-relative">
          <img src="<c:url value='/resources/images/dubai22.jpg'/>" alt="Beach Holidays" class="img-fluid rounded-top">
          <div class="color-overlay"></div>
        </div>
        <div class="card-content p-3 pt-4 position-relative">
          <div class="Pack-button bg-theme white px-3 py-2 rounded">
            <div class="entry-author">
              <i class="fa fa-umbrella-beach" aria-hidden="true"></i>
              <span class="fw-bold">Dubai Tour</span>
            </div>
          </div>
          <h3 class="mb-1 text-size">Luxury Places,Burj khalifa view</h3>
<p>Book Package to explore UAE Dubai with our luxury Package ,luxury Hotel stay and Transportation service </p>

          <h4 style="color: #029e9d;">Includes</h4>
          <ul class="itnry">
            <li><i class="bi bi-car-front"></i> <p>Transfers</p></li>
            <li><i class="bi bi-building"></i> <p>Hotels</p></li>
             <li> <i class="bi bi-fork-knife"></i><p>Meals</p></li>
          </ul>
          <div class="entry-meta">
            <p class="mb-0"><span class="theme fw-bold fs-5">Just ₹2,999</span> | Per person</p>
          </div>
          <div class="booking-btn mt-2">
  <a href="login" class="nir-btn-black w-100 d-block text-center">
    <i class="fa fa-lock"></i> Login to Explore
  </a>          </div>
        </div>
      </div>
    </div>
<!-- Card 8 End -->
<div class="col-md-4">
      <div class="card-item box-shadow rounded bg-white">
        <div class="card-image position-relative">
          <img src="<c:url value='/resources/images/kedarnath.jpeg'/>" alt="Beach Holidays" class="img-fluid rounded-top">
          <div class="color-overlay"></div>
        </div>
        <div class="card-content p-3 pt-4 position-relative">
          <div class="Pack-button bg-theme white px-3 py-2 rounded">
            <div class="entry-author">
              <i class="fa fa-umbrella-beach" aria-hidden="true"></i>
              <span class="fw-bold">Kedarnath</span>
            </div>
          </div>
          <h3 class="mb-1 text-size">Peaceful, Cold & Spritual</h3>
<p>Explore Kedarnath with our Under budget package with extreme facility.Booking Now for getting offer</p>

          <h4 style="color: #029e9d;">Includes</h4>
          <ul class="itnry">
            <li><i class="bi bi-car-front"></i> <p>Transfers</p></li>
            <li><i class="bi bi-building"></i> <p>Hotels</p></li>
             <li> <i class="bi bi-fork-knife"></i><p>Meals</p></li>
          </ul>
          <div class="entry-meta">
            <p class="mb-0"><span class="theme fw-bold fs-5">Just ₹2,999</span> | Per person</p>
          </div>
          <div class="booking-btn mt-2">
  <a href="login" class="nir-btn-black w-100 d-block text-center">
    <i class="fa fa-lock"></i> Login to Explore
  </a>          </div>
        </div>
      </div>
    </div>
    <!-- Cards End -->
      </div>
</div>
<!-- Enquiry Modal -->
<div class="modal fade" id="enquiryModal" tabindex="-1" aria-labelledby="enquiryModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      
      <div class="modal-header text-center">
        <h5 class="modal-title " id="enquiryModalLabel">Enquiry Form</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      
      <form method="post" action="submitEnq">
        <div class="modal-body">
              
             <%
             if(request.getAttribute("enquiryMsg") != null) {
                 String result = request.getAttribute("enquiryMsg").toString();
             %>
             <script>
                 alert('<%= result %>');
             </script>
             <%
             }
             %>

<div class="mb-3">
            <label for="name" class="form-label">Full Name</label>
            <input type="text" class="form-control"  name="name" required>
          </div>
          
          <div class="mb-3">
            <label for="mobile" class="form-label">Mobile Number</label>
            <input type="tel" class="form-control" name="mobno" required>
          </div>
          
          <div class="mb-3">
            <label for="email" class="form-label">Email Address</label>
            <input type="email" class="form-control" name="emailid" required>
          </div>
          
          <div class="mb-3">
            <label for="query" class="form-label">Your Query</label>
            <textarea class="form-control" id="query" name="query_msg" rows="3" required></textarea>
          </div>
        
        </div>
        
        <div class="modal-footer">
          <button type="submit" class="btn btn-success">Submit Enquiry</button>
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        </div>
      </form>
     
          </div>
  </div>
</div>
<!-- Enquiry Modal END -->


<div class="row main ms-5 me-5 mx-5 my-5" style="background-color: #f0f8ff !important; border-radius: 10px; box-shadow: 0 0 15px rgba(0,0,0,0.1);">
  <div class="contact d-flex flex-wrap">
    <div class="col-sm-6 p-4" style=" min-height: 260px; border-right: 1px solid #ccc;">
      <h2 class="text-center">About WorldYatra.com</h2>
      <p style="font-size: 1.1rem; line-height: 1.6;">WorldYatra.com is your trusted travel companion, offering exciting travel packages across India and abroad. Whether it's a relaxing beach vacation or an adventurous mountain escape, we make your dreams come true. With a simple booking process and 24/7 support, your perfect getaway is just a few clicks away!</p>
    </div>
    <div class="col-sm-6 p-4 text-dark" style=" min-height: 260px;">
      <h2 class="text-center mb-3" style="font-weight: 600;">Why Choose Us?</h2>
      <ul class="list-unstyled" style="font-size: 1.1rem;">
        <li>✅ Affordable & customizable packages</li>
        <li>✅ Experienced tour guides</li>
        <li>✅ 24/7 customer support</li>	
        <li>✅ 1000+ satisfied customers</li>
        <li>✅ Easy and secure bookings</li>
      </ul>
    </div>
  </div>
</div>
</div>

<jsp:include page="common/General_footer.jsp"></jsp:include>
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
