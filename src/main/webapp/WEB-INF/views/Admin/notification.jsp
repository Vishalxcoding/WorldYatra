<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>welcome to admin zone | dashboard</title>
 <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
<jsp:include page="../common/mylinks.jsp"></jsp:include>
<style>
            .container {
            background: #ffffff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
     
    
        
        .notification-box h1 {
            font-weight: bold;
            margin-bottom: 20px;
        }
        
        .notification-box .form-control {
            border-radius: 10px;
        }
        
        .notification-box .btn-primary {
            border-radius: 10px;
            padding: 10px 20px;
            font-size: 16px;
        }
    </style>

</head>
<body>
<jsp:include page="../common/admin_header.jsp"></jsp:include>
       <div class="container-fluid">
               
                 
               <div class="row main p-2" style="background-color:lightgray; min-height:500px;">
                   <div class="col-sm-3"></div>
                   <div class="col-sm-6">
                       <div class="container notification-box">
                           <h1 class="text-center text-primary"><i class="bi bi-bell-fill text-primary"></i>&nbsp;&nbsp;Notification</h1>
                                                      <%
    if (request.getAttribute("msg") != null) {
        String result = request.getAttribute("msg").toString();
    %>
        <p class="text-center red text-success h5"><%= result %></p>
    <%
    }
    %>
                           <form action="../Admin/saveEvent" method="post">

                           <div class="mb-3">
                           <label for="exampleFormControlTextarea1" class="form-label">Enter your message...</label>
  <textarea class="form-control" id="exampleFormControlTextarea1" rows="3" name="event_msg"></textarea>
</div>
<div class="text-center mt-5"><button type="submit" class="btn btn-primary text-center">Submit</button>
</div></form>
                           
                          
                         
                   </div></div>
                   <div class="col-sm-3"></div>
                   
               </div>
               
               <jsp:include page="../common/admin_footer.jsp"></jsp:include></div>
      
       <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
       <jsp:include page="../common/admin_footer.jsp"></jsp:include>
</body>
</html>