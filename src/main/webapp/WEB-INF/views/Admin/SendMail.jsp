<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Send Email</title>
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<jsp:include page="../common/admin_header.jsp"></jsp:include>
<div class="container-fluid">


<div class="row main p-2" style="background-color:lightgray;">
  <div class="container">
    <div class="row" style="height:500px;"> <!-- Fixed height row -->

      <!-- Image Column -->
      <div class="col-sm-6 d-flex" style="height:500px;">
        <img src="../resources/images/emailpic.avif" 
             style="height:100%; width:100%; object-fit:cover; border-radius:20px;" 
             alt="Beach Image"/>
      </div>

      <!-- Form Column -->
      <div class="col-sm-6 d-flex" style="height:500px;">
       
        <div class="form-section p-4 w-100" 
             style="background-color:azure; border-radius:20px; height:100%; display:flex; flex-direction:column; justify-content:center;">
             <%
    if (request.getAttribute("msg") != null) {
        String result = request.getAttribute("msg").toString();
    %>
        <p class="text-center bg-light text-success h5"><%= result %></p>
    <%
    }
    %>
          <h2 class="text-center text-dark mb-4 fw-bold">Send Email to Anyone..</h2>
          <form action="../Admin/SubmitMail" method="post">
            <div class="mb-3">
              <label class="form-label">Email address</label>
              <input type="email" class="form-control" id="Sendto" name="Sendto" placeholder="name@example.com">
            </div>
            <div class="mb-3">
              <label class="form-label">Subject</label>
              <input type="text" class="form-control" name="Subject" placeholder="Subject here">
            </div>
            <div class="mb-3">
              <label class="form-label">Message</label>
              <textarea class="form-control" name="Message" rows="5" placeholder="Write your message..."></textarea>
            </div>
            <div class="text-center">
              <button type="submit" class="btn btn-primary">Send</button>
            </div>
          </form>
        </div>
      </div>

    </div>
  </div>
</div></div>
<jsp:include page="../common/admin_footer.jsp"></jsp:include>



</body>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
$(document).ready(function(){
    url = window.location.href;
    equal_index = url.indexOf("=");
    if (equal_index > 0) {
        email = url.substr(equal_index + 1);
        $("#Sendto").val(email);
    }
});
</script>

</html>

