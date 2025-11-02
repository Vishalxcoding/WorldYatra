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
        .card-shadow {
            box-shadow: 0 0 15px rgba(0,0,0,0.15);
            border-radius: 15px;
            background-color: #ffffff;
            padding: 30px;
        }
    </style>
</head>
<body>
<jsp:include page="../common/admin_header.jsp" />
<div class="container-fluid">
  

  <div class="row g-0" style="height:500px; box-shadow: 0 2px 4px rgba(0,0,0,0.2); border-radius:0 20px 20px 0;"> <!-- g-0 removes column spacing -->

    <!-- Image Column -->
    <div class="col-sm-6" style="height:500px;">
      <img src="../resources/images/lock.jpg"
           style="height:100%; width:100%; object-fit:cover; border-radius:20px 0 0 20px;"
           alt="passimage"/>
    </div>

    <!-- Form Column -->
    <div class="col-sm-6">
      <div class="form-section w-100 h-100 d-flex flex-column justify-content-center"
           style="background-color:white; ">
        
        <% 
          if (request.getAttribute("msg") != null) {
              String result = request.getAttribute("msg").toString(); 
        %>
          <p class="text-center bg-light text-success h5"><%= result %></p>
        <% 
          } 
        %>

        <h2 class="text-center text-dark mb-4 fw-bold">
  Change Admin Password&nbsp;<i class="bi bi-shield-lock"></i>
</h2>


        <!-- Change Password Form -->
        <form action="../Admin/updatePass" method="post" class="px-4">

          <div class="mb-3">
            <label for="oldPassword" class="form-label">Old Password</label>
            <input type="password" class="form-control" id="oldPassword" name="cur_pass" required>
          </div>

          <div class="mb-3">
            <label for="newPassword" class="form-label">New Password</label>
            <input type="password" class="form-control" id="newPassword" name="new_pass" required>
          </div>

          <div class="mb-3">
            <label for="confirmPassword" class="form-label">Confirm New Password</label>
            <input type="password" class="form-control" id="confirmPassword" name="conf_pass" required>
          </div>

          <button type="submit" class="btn btn-primary w-100">Update Password</button>
        </form>
      </div>
    </div>
  </div>
  </div>

  <jsp:include page="../common/admin_footer.jsp" />

</body>
</html>
