<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String pkg_id = request.getParameter("pkg_id");
  if(pkg_id == null) pkg_id = "";
%>
<!DOCTYPE html>
<html>
<head>
  <title>Package Booking</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .form-card {
      border-radius: 10px;
    }
    .img-box {
      height: 100%;
      background-position: center;
      background-size: cover;
      border-radius: 10px;
      min-height: 400px;
    }
  </style>
</head>
<body>
<jsp:include page="../common/user_header.jsp"></jsp:include>

<div class="container-fluid">

  <div class="row g-4 shadow-lg p-3 form-card py-5">
    
    <!-- Left side: Image -->
    <div class="col-sm-6">
      <img src="../resources/images/booking.jpg"
           style="height:100%; width:100%; object-fit:cover; border-radius:20px 0 0 20px;"
           alt="passimage"/>
    </div>
    
    <div class="col-sm-6">
      <h3 class="text-center mb-4 text-primary">Book Your Package</h3>
      <%
        if (request.getAttribute("res") != null) {
          String result = request.getAttribute("res").toString();
      %>
        <p class="text-center red text-success h5"><%= result %></p>
      <%
        }
      %>
      
      <form action="SubmitBooking" method="post">
        
        <div class="my-3">
          <label class="form-label fw-semibold">Package ID</label>
          <input type="text" name="pkgId" class="form-control" value="<%=pkg_id %>" readonly>
        </div>

        <div class="mb-3">
          <label class="form-label fw-semibold">Travel Date</label>
          <input type="date" name="travel_date" class="form-control" required>
        </div>

        <div class="mb-3">
          <label class="form-label fw-semibold">No. of Adults</label>
          <input type="number" name="adult" class="form-control" min="1" max="20" required>
        </div>

        <div class="mb-3">
          <label class="form-label fw-semibold">Special Request / Remark</label>
          <textarea name="remark" rows="4" class="form-control" placeholder="special requirements..."></textarea>
        </div>

        <!-- Submit -->
        <div class="text-center">
          <button type="submit" class="btn btn-success px-4">Submit Booking</button>
        </div>
      </form>
    </div>
  </div></div>

<jsp:include page="../common/admin_footer.jsp"></jsp:include>


</body>
</html>
