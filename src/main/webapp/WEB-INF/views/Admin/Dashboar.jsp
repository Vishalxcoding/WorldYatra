<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="javax.servlet.http.HttpSession" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
    
        .container {
            background: #ffffff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        </style>

</head>
<body>
<jsp:include page="../common/admin_header.jsp"></jsp:include>
<div class="container-fluid">

<!-- Welcome Message -->
<div class="container mt-4 text-center">
    <h2>Welcome, Admin!</h2>
    <p class="text-dark h5">Manage your website activities from one place.</p>
</div>

<!-- Dashboard Cards -->
<div class="container mt-4">
    <div class="row g-4">
        <!-- Customer Profiles -->
<div class="col-md-4 col-sm-6">
    <div class="card bg-success text-white text-center shadow h-100">
        <div class="card-body position-relative">
            <i class="bi bi-person-lines-fill fs-1"></i>
            <h5 class="card-title mt-2">Customer Profiles</h5>
            
            <p class="card-text">View, Block, Delete Users</p>
            <a href="../Admin/costomerprofile" class="stretched-link"></a>
        </div>
    </div>
</div>

<!-- Manage Packages -->
<div class="col-md-4 col-sm-6">
    <div class="card bg-warning text-dark text-center shadow h-100">
        <div class="card-body position-relative">
            <i class="bi bi-box-seam fs-1"></i>
            <h5 class="card-title mt-2">Manage Packages</h5>
            <p class="card-text">Add Packages</p>
            <a href="../Admin/AddPackage" class="stretched-link"></a>
        </div>
    </div>
</div>

<!-- Bookings -->
<div class="col-md-4 col-sm-6">
    <div class="card bg-info text-white text-center shadow h-100">
        <div class="card-body position-relative">
            <i class="bi bi-journal-check fs-1"></i>
            <h5 class="card-title mt-2">Bookings</h5>
            <p class="card-text">View all travel bookings</p>
            <a href="../Admin/SaveBookings" class="stretched-link"></a>
        </div>
    </div>
</div>

<!-- Complaints -->
<div class="col-md-4 col-sm-6">
    <div class="card bg-danger text-white text-center shadow h-100">
        <div class="card-body position-relative">
            <i class="bi bi-exclamation-triangle fs-1"></i>
            <h5 class="card-title mt-2">Complaints</h5>
            <p class="card-text">Handle customer complaints</p>
            <a href="../Admin/ManageComplain" class="stretched-link"></a>
        </div>
    </div>
</div>

<!-- Feedback -->
<div class="col-md-4 col-sm-6">
    <div class="card bg-light text-dark text-center shadow h-100">
        <div class="card-body position-relative">
            <i class="bi bi-chat-left-text fs-1"></i>
            <h5 class="card-title mt-2">Feedback</h5>
            <p class="card-text">Read user feedback</p>
            <a href="../Admin/ManageFeedback" class="stretched-link"></a>
        </div>
    </div>
</div>

<!-- Enquiries -->
<div class="col-md-4 col-sm-6">
    <div class="card bg-secondary text-white text-center shadow h-100">
        <div class="card-body position-relative">
            <i class="bi bi-question-circle fs-1"></i>
            <h5 class="card-title mt-2">Enquiries</h5>
            <p class="card-text">Manage all enquiries</p>
            <a href="../Admin/ManageEnquiry" class="stretched-link"></a>
        </div>
    </div>
</div>

<!-- Notifications -->
<div class="col-md-4 col-sm-6">
    <div class="card bg-dark text-white text-center shadow h-100">
        <div class="card-body position-relative">
            <i class="bi bi-bell fs-1"></i>
            <h5 class="card-title mt-2">Notifications</h5>
            <p class="card-text">Admin alerts and updates</p>
            <a href="../Admin/notification" class="stretched-link"></a>
        </div>
    </div>
</div>
	
    </div>
</div></div>
<!-- Footer -->
<footer class="bg-dark text-light py-3 mt-5 w-100">
    <div class="container-fluid">
        <div class="row">
            <div class="col-12 text-center">
                <p class="mb-0" style="font-size: 15px;">
                    <b>&copy; 2025 <a href="../home" style="color: #00d9ff; text-decoration:none;">WorldYatra.com</a></b> — All Rights Reserved |
                    <span class="text-info">Designed & Developed by: Vishal Agnihotri</span>
                </p>
            </div>
        </div>
    </div>
</footer>

<!-- JS for Bootstrap dropdown -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
