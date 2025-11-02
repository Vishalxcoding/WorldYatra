<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<head>
    <meta charset="UTF-8">
    <!-- Bootstrap CSS (v5.3) -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    
       <!-- Internal CSS -->
    <style>
.img_logo {
  max-height: 120px;
  width: 90%;
  object-fit: cover;
}

 .nav-item {
  flex-direction: row !important;
  align-items: center;
}

            .nabb {
    height: 70px;
    padding-top: 0;
    padding-bottom: 0;
    align-item:center;
    }

     .nav-link:hover::after{
width:100%;
}
.nav-link::after {
  content: '';
  display: block;
  height: 2px;

  background: orange;
  width: 0%;
  transition: 0.5s;
}
.nav-link:hover i{
        color:orange;
        }
        
        .login-container {
        display: flex;
        height: 400px;
        background: white;
        border-radius: 10px;
        box-shadow: 0 0 15px rgba(0,0,0,0.2);
        overflow: hidden;
        max-width: 100%;
        width: 100%;
        margin: auto;
        }
        .login-image {
    width: 50%;
    position: relative;
    background-image: url('<c:url value="/resources/images/destination.avif"/>');
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 20px;
}
    .login-form {
        width: 50%;
        padding: 40px;
        overflow-y: auto;
                }

    .login-form h3 {
        margin-bottom: 30px;
        text-align: center;
                   }

    {
        .login-container {
            flex-direction: column;
            
                          }

        .login-image,
        .login-form {
            width: 160%;
                     }
                  
        .login-image {
            height: 200px;
                     }
        
    }
    .form-label{
    color:black;
    font-weight:600; 	
    
    }
    
        .login-image .overlay-text {
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    font-size: 44px;
    font-weight: bold;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.7);
 }
 
  </style>
</head>
<div class="row main bg-warning" style="min-height: 40px;">
<!-- <div class="col-sm-1 "></div> -->
<div class="col-sm-4 text-center text-dark pt-1 m-0p" style="min-height: 40px;">
<i class="bi bi-telephone-fill" ></i>&nbsp; +91 8897899798</div>
<div class="col-sm-4 text-center text-dark pt-1" >
<i class="bi bi-envelope-fill" style="min-height: 40px;"></i> &nbsp;Worldyatra@gmail.com
</div>
<!-- <div class="col-sm-2"></div> -->
<div class="col-sm-4 text-center center mt-1 ">
        
        <i class="bi bi-facebook icon me-3 " style="color:blue;font-size:20px"></i>
        <i class="bi bi-twitter-x me-3" style="color:azure;font-size:20px"></i>
        <i class="bi bi-instagram me-3" style="color:red;font-size:20px"></i>
        <i class="bi bi-whatsapp " style="color:green;font-size:20px"></i>
     </div>
</div>
<div class="row header" style="min-height:100px;background-color:black;">
        <div class="col-sm-3 logo-container text-start">
              <a href="home"><img class="img_logo" src="<c:url value='/resources/images/worldlogo.png'/>"
              /></a>
 
        </div>
        <div class="col-sm-9 sitename text-center text-light pt-3 pe-5 h1">
                 <a href="home" style="text-decoration:none; color:white; padding-right:60px;">WorldYatra.com !! </a>
                 <p class="text-warning h6">
                 ----------A tour for your dream destination
                 </p>
                 
        </div>
        
</div>
<!-- navbar start -->
<div class="row menus" style="min-height:70px; background-color:black;">
  <div class="col-sm-12 p-0 m-0" style="min-height: 70px;">
    <nav class="navbar navbar-expand-lg navbar-light bg-light nabb">
      <div class="container-fluid">
        <!-- Toggler for mobile -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent"
          aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
          <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Nav items -->
        <div class="collapse navbar-collapse " id="navbarContent" >
          <ul class="navbar-nav mb-2 text-start mb-lg-0" >
            <li class="nav-item">
              <a class="nav-link active ps-3 mx-4" href="home"><i class="bi bi-house-door me-2"></i>Home</a>
            </li>
            <li class="nav-item">
              <a class="nav-link active pe-3 mx-3" href="<c:url value='Blogs'/>"><i class="bi bi-journal-text"></i>&nbsp; Blogs</a>
            </li>
            <li class="nav-item">
              <a class="nav-link active pe-3 mx-3" href="<c:url value='Packages'/>"><i class="bi bi-journal-text"></i>&nbsp; Packages</a>
            </li>
            <li class="nav-item">
              <a class="nav-link active pe-3 mx-3" href="<c:url value='/About_US'/>"><i class="bi bi-info-circle"></i>&nbsp; About Us</a>
            </li>
            <li class="nav-item">
              <a class="nav-link active pe-3 mx-3" href="<c:url value='/Contact_US'/>"><i class="bi bi-telephone"></i>&nbsp; Contact Us</a>
            </li>
            <li class="nav-item">
              <button type="button" class="nav-link active pe-3 btn btn-link" data-bs-toggle="modal"
                data-bs-target="#loginModal"><i class="bi bi-box-arrow-in-right"></i>&nbsp; Login/Register</button>
            </li>
          </ul>
        </div>
      </div>
    </nav>
  </div>
</div>
<!-- navbar end -->

<!-- Modal Login Start -->
<div class="modal fade" id="loginModal" tabindex="-1" aria-labelledby="loginModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title w-100 text-center" id="loginModalLabel">Login</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <div class="modal-body">
      <div class="login-container">

          <!-- Left Image -->
          <div class="login-image">
          <div class="overlay-text" style="background-color: rgba(0, 0, 0, 0.5); padding: 10px; border-radius: 10px;">
  Welcome to <br> WorldYatra!
</div>
  </div>

          <!-- Right Form -->
          <div class="login-form">
           <% 
if(request.getAttribute("loginMsg")!= null) {
    String result = request.getAttribute("loginMsg").toString();
%>
 <p class="text-center red text-danger"><%=result%></p>
 <script>
    var loginModal = new bootstrap.Modal(document.getElementById('loginModal'));
    loginModal.show();
</script>
 
<%
}
%><form action="processlogin" method="post">
              <div class="mb-3">
                <label  class="form-label">User ID (Email)</label>
                <input type="text" class="form-control"  name="email" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" class="form-control" name="password" required>
              </div>

              <div class="mb-3">
                <label  class="form-label">Select User Type</label>
                <select class="form-select" name="UserType" required>
                  <option value="">--Select--</option>
                  <option value="ADMIN">Admin</option>
                  <option value="USER">User</option>
                </select>
              </div>

              <div class="d-grid">
                <button type="submit" class="btn btn-primary mt-2">Login</button>
              </div>
              <p class="mt-3 text-center">
                New user? <a href="Register" class="text-primary">Register here</a>
              </p>
             </form>
          </div>
     </div> 
     
          </div>
          
      </div>
      
      </div>
      
      </div>

