<%@page import="com.mysql.cj.xdevapi.Result"%>
<%@page import="java.sql.ResultSet"%>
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
        }</style>
    
</head>	
<body>
<jsp:include page="../common/admin_header.jsp"></jsp:include>
<div class="container-fluid">

<div class="container mt-4 text-center">
    <h2>Manage Feedback !</h2>
    <p class="text-muted">Manage your website activities from one place.</p>
</div>

<%
if (request.getAttribute("result") != null) {
    ResultSet rs=(ResultSet)request.getAttribute("result");
   
    try {
    	 %>

    <table class="tbl table table-striped">
    <tr>
    <th>F_Id</th>
    <th>User ID</th>
    <th>Feedback Topic</th>
    <th>Feedback Message</th>
    <th>Feedback Date</th>
    <th>Name</th>
    <th>Picture</th>
    <%
        while (rs.next())
        { String name,pic_file;
            int fid = rs.getInt("fid");

            String userid = rs.getString("userid");
            String subject =rs.getString("title");
            String feed_msg = rs.getString("f_msg");
            String dt = rs.getString("f_dt");
            name=rs.getString("name");
            pic_file=rs.getString("picfilename");
            
            
            
            out.print("<tr><td>" + fid + "</td><td>" + userid + "</td><td>" + subject + "</td><td>" + feed_msg + "</td><td>" + dt + "</td><td>" + name + "</td><td><img src='../resources/user_pics/" + pic_file +
            		"' style='width:60px; height:70px;' /></td></tr>");
        }
%>
</table>
<%
    } catch (Exception e) {
        out.print("<div class='text-danger text-center'>Sorry! Due to a technical error, we are unable to process your request: " + e.getMessage() + "</div>");
    }
} else
{
	out.print("<h2 class='text-center text-warning bg-dark mt-2'>No records in Database</h2>");
}

%>
    


</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<jsp:include page="../common/admin_footer.jsp"></jsp:include>
</body>

</html>
