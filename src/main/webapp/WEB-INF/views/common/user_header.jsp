<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Zone</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        .img_logo {
  max-height: 120px;
  width: 90%;
  object-fit: cover;
}
        
        .header {
           background-color: black;
            
            
            color: white;
            padding: 15px 0;
        
            
        }
        .sitename a {
            text-decoration: none;
            color: white;
        }
        .sitename p {
            margin: 0;
        }
        
    </style>
</head>
<body>
<!-- Header -->
<div class="row header gx-0" style="min-height:100px;background-color:black; margin: 0;">

        <div class="col-sm-3 logo-container">
              <a href="../home"><img class="img_logo" src="<c:url value='../resources/images/worldlogo.png'/>"
              /></a>
 
        </div>	
        <div class="col-sm-7 sitename text-center text-light pt-3 h1">
                 <a href="home" style="text-decoration:none; color:white;">WorldYatra.com !! </a>
                 <p class="text-warning h6">
                 ----------A tour for your dream destination
                 </p>
                 
        </div>
</div>

<!-- Top Navbar -->
<nav class="navbar navbar-expand-xl navbar-dark bg-dark w-100">
    <div class="container-fluid">
        <a class="navbar-brand" href="../User/welcome">User Dashboard</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarContent" aria-controls="navbarContent"
                aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Nav Items -->
        <div class="collapse navbar-collapse" id="navbarContent">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="../User/welcome">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="../User/ManageEnquiry"></a></li>
                <li class="nav-item"><a class="nav-link" href="../User/ExplorePackage"> Explore Packages</a></li>
                <li class="nav-item"><a class="nav-link" href="../User/Feedback">Feedback</a></li>
                <li class="nav-item"><a class="nav-link" href="../User/Complain">Complain</a></li>
                <li class="nav-item dropdown">
                    <button class="btn btn-outline-light dropdown-toggle" id="settingsDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                        Settings
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="settingsDropdown">
                        <li><a class="dropdown-item" href="../User/ResetPassword">Change Password</a></li>
                        <li><a class="dropdown-item" href="../User/logout">Logout</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Bootstrap Bundle JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    function openSettingsDropdown() {
        const dropdownToggle = document.getElementById('settingsDropdown');
        const dropdownInstance = bootstrap.Dropdown.getOrCreateInstance(dropdownToggle);
        dropdownInstance.show();
    }
</script>

</body>
</html>
