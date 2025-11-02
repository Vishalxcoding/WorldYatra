<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<style>
    .dashboard-card {
        transition: all 0.3s ease;
        cursor: pointer;
    }
    .dashboard-card:hover {
        transform: scale(1.03);
        box-shadow: 0 0 10px rgba(0,0,0,0.2);
    }
</style>
</head>
<body>
<jsp:include page="../common/user_header.jsp"></jsp:include>

<div class="container-fluid">
    

    <!-- Welcome Message -->
    <div class="container mt-4 mb-5">
        <div class="text-center mb-4">
           <h2>Welcome, <%= session.getAttribute("userName") != null ? session.getAttribute("userName") : "User" %>&nbsp;!</h2>

            <p class="text-muted">Manage your dashboard activities from one place.</p>
        </div>

        <!-- Dashboard Grid -->
        <div class="row row-cols-1 row-cols-md-3 g-4">
            <!-- Complain -->
            <div class="col">
                <div class="card dashboard-card text-center p-3">
                    <i class="bi bi-exclamation-triangle display-5 text-danger"></i>
                    <h5 class="mt-3">Complain</h5>
                    <p>Report an issue or inconvenience.</p>
                    <a href="../User/Complain" class="btn btn-outline-danger btn-sm">Open</a>
                </div>
            </div>
            <!-- Feedback -->
            <div class="col">
                <div class="card dashboard-card text-center p-3">
                    <i class="bi bi-chat-left-text-fill display-5 text-primary"></i>
                    <h5 class="mt-3">Feedback</h5>
                    <p>Share your experience with us.</p>
                    <a href="../User/Feedback" class="btn btn-outline-primary btn-sm">Open</a>
                </div>
            </div>
            <!-- Change Password -->
            <div class="col">
                <div class="card dashboard-card text-center p-3">
                    <i class="bi bi-shield-lock-fill display-5 text-dark"></i>
                    <h5 class="mt-3">Change Password</h5>
                    <p>Keep your account secure.</p>
                    <a href="../User/ResetPassword" class="btn btn-outline-dark btn-sm">Open</a>
                </div>
            </div>
          
            <!-- Write Blogs -->
            <div class="col">
                <div class="card dashboard-card text-center p-3">
                    <i class="bi bi-pencil-square display-5 text-warning"></i>
                    <h5 class="mt-3">Write Blog</h5>
                    <p>Share your travel stories.</p>
                    <a href="../User/WriteBlog" class="btn btn-outline-warning btn-sm">Open</a>
                </div>
            </div>
            <!-- Explore Packages -->
            <div class="col">
                <div class="card dashboard-card text-center p-3">
                    <i class="bi bi-globe2 display-5 text-info"></i>
                    <h5 class="mt-3">Explore Packages</h5>
                    <p>Discover travel packages and offers.</p>
                    <a href="../User/ExplorePackage" class="btn btn-outline-info btn-sm">Explore</a>
                </div>
            </div>
        </div>
    </div>
    </div>

    <jsp:include page="../common/admin_footer.jsp"></jsp:include>


</body>
</html>
