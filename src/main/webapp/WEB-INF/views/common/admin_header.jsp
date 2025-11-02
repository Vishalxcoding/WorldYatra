<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Admin Panel</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <!-- Bootstrap 5 CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
  <style>
  
  .img_logo {
  max-height: 150px;
  width: auto;
  object-fit: contain;
}

  
  body {
    margin: 0;
    padding: 0;
  }
    .top-navbar {
      height: 30px;
      font-size: 14px;
    }
    .offcanvas {
      width: 250px;
    }
    
   
  .dropdown-hover:hover .dropdown-menu {
    display: block;
    margin-top: 0;
  }
 
  
</style>
    
 
</head>
<body>

<div class="row header gx-0" style="min-height:100px; background-color:black; margin: 0;">
  <div class="col-md-3 col-12 logo-container d-flex align-items-center justify-content-center p-2">
    <a href="../home">
      <img class="img_logo" src="<c:url value='/resources/images/worldlogo.png'/>" alt="WorldYatra Logo">
    </a>
  </div>

  <!-- Site Name Column -->
  <div class="col-md-9 col-12 sitename text-light d-flex flex-column justify-content-center align-items-center text-center">
    <a href="../home" class="h1 text-white text-decoration-none">WorldYatra.com !!</a>
    <p class="text-warning h6">---------- A tour for your dream destination</p>
  </div>

</div>

<!-- Top Navbar with Menu button -->
<nav class="navbar navbar-expand-xl navbar-dark w-100 bg-dark m-0 p-0 top-navbar" style="min-height:60px;">
  <div class="container-fluid">
    
    <div class="d-flex flex-row flex-nowrap overflow-auto">
  <ul class="navbar-nav flex-row">
    <li class="nav-item me-3">
      <a class="nav-link text-white" href="../Admin/Dashboard">Dashboard</a>
    </li>
    <li class="nav-item me-3">
      <a class="nav-link text-white" href="../Admin/ManageEnquiry">Manage Enquiry</a>
    </li>
    <li class="nav-item me-3">
      <a class="nav-link text-white" href="../Admin/ManageComplain">Manage Complain</a>
    </li>
    <li class="nav-item me-3">
      <a class="nav-link text-white" href="../Admin/SendMail">Send Mail</a>
    </li>
  </ul>
</div>


    <button class="btn btn-sm btn-outline-light me-2" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasSidebar" aria-controls="offcanvasSidebar">
      <i class="bi bi-list"></i>
    </button>
  </div>
</nav>

<!-- Sidebar -->
<div class="offcanvas offcanvas-end bg-dark text-white" tabindex="-1" id="offcanvasSidebar" aria-labelledby="offcanvasSidebarLabel">
  <div class="offcanvas-header">
    <h5 class="offcanvas-title" id="offcanvasSidebarLabel">Menu</h5>
    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="offcanvas" aria-label="Close"></button>
  </div>
  <div class="offcanvas-body">
    <ul class="nav flex-column">
      <li class="nav-item">
        <a class="nav-link text-white" href="../Admin/Dashboard">Dashboard</a>
      </li>
      <li class="nav-item">
        <a class="nav-link text-white" href="../Admin/costomerprofile">Manage User</a>
      </li>
      <li class="nav-item">
        <a class="nav-link text-white" href="../Admin/ManageEnquiry">Manage Enquiry</a>
      </li>
      <li class="nav-item">
        <a class="nav-link text-white" href="../Admin/ManageComplain">Manage Complain</a>
      </li>
      <li class="nav-item">
        <a class="nav-link text-white" href="../Admin/ManageFeedback">Manage Feedback</a>
      </li>
      <li class="nav-item">
        <a class="nav-link text-white" href="../Admin/SendMail">Send Mail</a>
      </li>
      <li class="nav-item dropdown mt-2 dropdown-hover">
  <a class="nav-link dropdown-toggle text-white" href="#" id="settingsDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
    Settings
  </a>
  <ul class="dropdown-menu" aria-labelledby="settingsDropdown">
    <li><a class="dropdown-item" href="../Admin/changepass">Change Password</a></li>
    <li><hr class="dropdown-divider"></li>
    <li><a class="dropdown-item text-danger" href="../Admin/logout">Logout</a></li>
  </ul>
</li>

    </ul>
  </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
