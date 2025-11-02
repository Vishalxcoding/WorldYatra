<%@page import="org.springframework.web.context.request.RequestAttributes"%>
<%@page import="java.sql.ResultSet"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Customer Profiles</title>
    
    <!-- ✅ Correct Bootstrap & Icons Links -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
    <style >
    .trend-item {
  width: 100%;
  max-width: 400px;
  margin: auto;
  border-radius: 15px;
  overflow: hidden;
  background-color: white;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
  position: relative;
}

.trend-image img {
  width: 100%;
  height: 220px;
  display: block;
}

.color-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(2, 67, 57, 0.3);
}

.trend-content {
  padding: 20px;
  position: relative;
}

.Pack-button {
  background: orange;
  color: #fff;
  display: inline-block;
  font-size: 14px;
}

.trend-content h3 {
  font-size: 20px;
  margin-top: 10px;
  color: #333;
}

.trend-content h3 a {
  text-decoration: none;
  color: inherit;
}

.trend-content h4 {
  margin-top: 10px;
  font-weight: bold;
}

.itnry {
  display: flex;
  gap: 10px;
  list-style: none;
  padding: 0;
  
  margin-top: 10px;
}

.itnry li {
  text-align: center;
  flex: 1;
  font-size:17px;
}

.itnry figure {
  margin: 0;
  height: 50px;
}

.itnry img {
  max-height: 40px;
  width: auto;
}

.entry-meta {
  margin-top: 15px;
}

.theme {
  color: #029e9d;
}

.booking-btn {
  display: flex;
  gap: 10px;
  margin-top: 10px;
}
    </style>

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

            </style>
</head>
<body>
<jsp:include page="../common/admin_header.jsp"></jsp:include>
<div class="container-fluid">

<!-- Welcome Message -->
<div class="container mt-4 text-center">
    <h2>Manage All Bookings !</h2>
    <p class="text-muted">Manage your All Costomers from one place.</p>
</div>

<div class="container mt-4">
    <h3 class="mb-4 text-center">All Customer Profiles</h3>
    <%
if (request.getAttribute("result")!= null) {
    ResultSet rs=(ResultSet)request.getAttribute("result");

    try {
%>
    <table class="tbl table table-striped">
        <thead class="table-dark text-center">
            <tr>
                <th>S no.</th>
                <th>Name</th>
                <th>Photo</th>
                <th>Gender</th>
                <th>EmailId</th>
                <th>Mobile No.</th>
                <th>Address</th>
                <th>Pincode</th>
                <th>Date</th>
            </tr>
        </thead>
        <tbody>
        <%
            int x = 1;
            while (rs.next()) {
        %>
            <tr>
                <td class="text-center"><%= x++ %></td>
                <td><%= rs.getString("name") %></td>
                <td>
                    <img src="../resources/user_pics/<%= rs.getString("picfilename") %>" alt="User Photo" width="60" height="100" style="object-fit:cover;">
                </td>
                <td><%= rs.getString("gender") %></td>
                <td><%= rs.getString("emailid") %></td>
                <td><%= rs.getString("mobno") %></td>
                <td><%= rs.getString("address") %></td>
                <td><%= rs.getString("pin") %></td>
                <td><%= rs.getString("registeredon") %></td>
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
