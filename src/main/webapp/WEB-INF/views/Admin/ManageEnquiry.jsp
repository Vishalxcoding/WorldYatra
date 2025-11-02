<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Manage Enquiries</title>
    <style>
        
        .container {
            background: #ffffff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
    </style>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
</head>
<body>
<jsp:include page="../common/admin_header.jsp"></jsp:include>
<div class="container mt-4 text-center">
    <h2>Manage Enquiry !</h2>
    <p class="text-muted">Manage your All Enquiries !!  from one place.</p>
</div>
<%
if (request.getAttribute("result") != null) {
    ResultSet rs = (ResultSet) request.getAttribute("result");
    try {
%>
    <table class="tbl table table-striped mt-3">
    
        <tr>
            <th>Enq_Id</th>
            <th>Name</th>
            <th>Mobile no.</th>
            <th>Email</th>
            <th>Query_msg</th>
            <th>Asked_on</th>
            <th>Reply</th>
        </tr>
<%
        while (rs.next())
        {
        	
            int eid = rs.getInt("enq_Id");
            String name = rs.getString("name");
            String mobno = rs.getString("mobno");
            String emailid = rs.getString("emailid");
            String msg = rs.getString("query_msg");
            String dt = rs.getString("enq_dt");
           
            
           

            

            out.print("<tr><td>" + eid + "</td><td>" + name + "</td><td>" + mobno + "</td><td>" + emailid + "</td><td>" + msg + "</td><td>" + dt + "</td><td><a href='../Admin/SendMail?em=" + emailid + "'>Send Email</a></td></tr>");
        }
%>
    </table>
<%
    } catch (Exception e) {
        out.print("<div class='text-danger text-center'>Sorry! Due to a technical error, we are unable to process your request: " + e.getMessage() + "</div>");
    }
} else {
    out.print("<h2 class='text-center text-warning bg-dark mt-2'>No records in Database</h2>");
}

%>
    
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<jsp:include page="../common/admin_footer.jsp"></jsp:include>
</body>
</html>
