<%@page import="java.sql.ResultSet"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>WorldYatra !</title>
        <jsp:include page="../common/mylinks.jsp"></jsp:include>
        <!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
    <body>
    <jsp:include page="../common/user_header.jsp"></jsp:include>
    <div class="container-fluid">
    
        <div class="heading text-center mt-3 h2 mb-5 text-dark" style="font-size:44px;">Trending Packages !</div>
         <!-- Our Blogs Section -->
<div class="row">
<%
if (request.getAttribute("result") != null) {
    ResultSet rs = (ResultSet) request.getAttribute("result");
    try {
        while (rs.next()) {
%>
  <div class="col-md-4 mb-4 d-flex">
    <div class="card w-100 shadow-sm rounded-3">
      
      <!-- Image -->
      <div style="height: 220px; overflow: hidden;">
        <img src="../resources/pkg_pics/<%=rs.getString("pkg_photo") %>" 
             class="card-img-top w-100 h-100"
             style="object-fit: cover;" 
             alt="Package Image">
      </div>
      
      <!-- Card Body -->
      <div class="card-body py-3 px-3">
        
        <div class="d-flex justify-content-between align-items-center mb-2">
        <h6 class="text-success h4 mb-2"><i class="bi bi-geo-alt-fill me-1"></i><%=rs.getString("destination") %></h6>
        <span style="font-size: 14px; background-color: #ffc107; color: white; padding: 3px 10px; border-radius: 8px;"><%=rs.getString("duration") %></span></div>
        <p class="card-text text-secondary mb-2" style="font-size: 16px;"><%=rs.getString("pkg_desc") %></p>

        <h5 class="my-4 text-success fw-bold">Includes</h5>
        <div class="d-flex justify-content-start align-items-center gap-3 mb-2 flex-wrap">
          <div class="d-flex flex-column align-items-center text-center">
            <i class="bi bi-car-front fs-4 text-dark"></i>
            <small>Transfers</small>
          </div>
          <div class="d-flex flex-column align-items-center text-center">
            <i class="bi bi-building fs-4 text-dark"></i>
            <small>Hotels</small>
          </div>
          <div class="d-flex flex-column align-items-center text-center">
            <i class="bi bi-fork-knife fs-4 text-dark"></i>
            <small>Meals</small>
          </div>
        </div>

        <div class="d-flex justify-content-between align-items-center mb-2">
        <span class="fw-semibold text-dark" style="font-size: 16px;">
          <b>Price:</b> 
          <span class="text-danger fw-bold">₹<%=rs.getString("pkg_price") %></span>
        </span>
        <a href="Booking?pkg_id=<%=java.net.URLEncoder.encode(rs.getString("pkg_id"), "UTF-8")%>" 
        class="btn text-center btn-primary mt-3 btn-sm" style="width:50%">
          <i class="bi bi-info-circle"></i> Book Now
        </a></div>
      </div>
      </div>
    </div>

  
<%
        }
    } catch (Exception e) {
        out.print("<div class='text-danger text-center'>Technical error: " + e.getMessage() + "</div>");
    }
} else {
    out.print("<h2 class='text-center text-warning bg-dark mt-2'>No records in Database</h2>");
}
%>
</div></div>
        <jsp:include page="../common/admin_footer.jsp"></jsp:include>
   </body>
</html>
