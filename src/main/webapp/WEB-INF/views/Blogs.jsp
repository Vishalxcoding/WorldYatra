<%@page import="java.sql.ResultSet"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>WorldYatra !</title>
        <jsp:include page="common/mylinks.jsp"></jsp:include>
        <!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
    <body>
    <div class="container-fluid">
    
    
        <jsp:include page="common/General_header.jsp"></jsp:include>
        <div class="heading text-center mt-3 h2 mb-3 text-dark" style="font-size:44px;">Trending Blogs !</div>
        <a href="login" class="btn btn-outline-primary">Login</a>
        
         <!-- Our Blogs Section -->
    
      
<%
if (request.getAttribute("result") != null) {
    ResultSet rs = (ResultSet) request.getAttribute("result");
    try { 
        while (rs.next()) {
%>

<div class="row bg-light mt-3" style="box-shadow: 0 4px 8px rgba(0,0,0,0.2); border-radius:14px;">
        <div class="col-sm-3 mt-3">
          <img src="resources/travel_pics/<%=rs.getString("photo_file") %>" style="height: 100%; width: 100%; max-height: 300px; object-fit: cover;">
        </div>
        <div class="col-sm-4 d-flex flex-column justify-content-center p-3">
          <h5 class="card-title mb-3 text-start">Title:- <%=rs.getString("title") %></h5>
          <p class="mb-1"><b>Location:-</b> <%=rs.getString("location") %></p>
          <p class="mb-1"><b>UserId:-</b> <%=rs.getString("userid") %></p>
          <p class="mb-0"><b>Travel Date:-</b> <%=rs.getString("travel_date") %></p>
      </div>
        
     <div class="col-sm-5 p-3 d-flex flex-column justify-content-start" style="border-radius: 15px;">
               <h5 class="text-light text-center mb-3" style="background-color: #343a40; padding: 10px; border-radius: 10px;">BlogPost</h5> 
         <div style="background: orange; padding: 10px; border-radius: 10px; overflow:auto; height:230px; width:100%;">
             <p class="card-text mb-0 text-light" style="font-style: italic; font-size: 1.1rem;">
                     <span style="font-size: 2rem; color: black; font-weight: bold;">“</span>
                         <%= rs.getString("content") %>
                     <span style="font-size: 2rem; color: black; font-weight: bold;">”</span>
            </p>
            </div>
          </div>
    </div>


    
  

<%
        }
    } catch (Exception e) {
        out.print("<div class='text-danger text-center'>Sorry! Due to a technical error, we are unable to process your request: " + e.getMessage() + "</div>");
    }
} else {
    out.print("<h2 class='text-center text-warning bg-dark mt-2'>No records in Database</h2>");
}
%>
  


                  
        <jsp:include page="common/General_footer.jsp"></jsp:include></div>
   </body>
</html>
