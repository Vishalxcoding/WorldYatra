<%@page import="org.springframework.web.context.request.RequestAttributes"%>
<%@page import="java.sql.ResultSet"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Customer Profiles</title>
    
    <!-- ✅ Correct Bootstrap & Icons Links -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">

    <style>
        body {
            background-color: #f8f9fa !important;
        }

        .container {
            background: #ffffff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        h3 {
            color: #0d6efd;
            font-weight: bold;
        }

        .table {
            border-radius: 10px;
            overflow: hidden;
        }

        .table th {
            background-color: #0d6efd !important;
            color: white !important;
        }

        .table-striped > tbody > tr:nth-of-type(odd) {
            background-color: #f2f8ff !important	;
        }

        .btn-info {
            background-color: #0dcaf0 !important;
            border: none;
        }

        .btn-danger[disabled] {
            opacity: 0.6;
            cursor: not-allowed;
        }

        .btn i {
            margin-right: 5px;
        }

        .table td, .table th {
            vertical-align: middle;
        }
    </style>
</head>
<body>
<jsp:include page="../common/admin_header.jsp"></jsp:include>
<div class="container-fluid">

<!-- Welcome Message -->
<div class="container mt-4 text-center">
    <h2>Manage bookings !</h2>
    <p class="text-muted">Manage your All Bookings from one place.</p>
</div>

<div class="container mt-4">
    <h3 class="mb-4 text-center">All Customer Bookings</h3>
    <%
if (request.getAttribute("result")!= null) {
    ResultSet rs=(ResultSet)request.getAttribute("result");

    try {
%>
    <table class="tbl table table-striped">
        <thead class="table-dark text-center">
            <tr>
                <th>S no.</th>
                <th>Package Id</th>
                <th>User Id</th>
                
                <th>Travel Date</th>
                <th>Adults</th>
                <th>Remark</th>
                <th>Book on</th>
                
                           </tr>
        </thead>
        <tbody>
        <%
            int x = 1;
            while (rs.next()) {
        %>
            <tr>
                <td class="text-center"><%= x++ %></td>
                
                
                <td><%= rs.getString("pkg_id") %></td>
                <td><%= rs.getString("userid") %></td>
                <td><%= rs.getString("start_date") %></td>
                <td><%= rs.getString("adults") %></td>
                <td><%= rs.getString("remark") %></td>
                <td><%= rs.getString("book_on") %></td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
<%
    } catch (Exception e) {
        out.print("<div class='text-danger text-center'>Sorry! Due to a technical error, we are unable to process your request: " + e.getMessage() + "</div>");
    }
} else {
    out.print("<h2 class='text-center text-warning bg-dark mt-2'>No records in Database</h2>");
}
%>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script></div>
<jsp:include page="../common/admin_footer.jsp"></jsp:include>
</body>
</html>
