<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>

<meta charset="ISO-8859-1">
<title>Feedback Form</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body>
<jsp:include page="../common/user_header.jsp" />

<div class="container mt-5 " style="box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);">
    <div class="row justify-content-center">
                        <!-- Image Section -->
                <div class="col-sm-6 p-0" style="height:500px;">
                    <img src="../resources/images/complain.jpg"
                         alt="Feedback"
                         style="width:100%; height:100%; object-fit:cover;" />
                </div>

                <div class="col-sm-6 p-4 d-flex flex-column justify-content-center" style="height:500px;">
                    <h3 class="text-center mb-4">Complain Form</h3>
    <%
    if (request.getAttribute("res") != null) {
        String result = request.getAttribute("res").toString();
    %>
        <p class="text-center red text-success h5"><%= result %></p>
    <%
    }
    %>

    <form action="../User/saveComplain" method="post">
     
               <div class="mb-3">
            <label for="complain_topic" class="form-label">Topic of Complain</label>
            <input type="text" class="form-control h6"  name="subject" required>
        </div>

        <div class="mb-3">
            <label class="form-label h6">Type your Complain Message</label>
            <textarea class="form-control" id="msg" name="comp_msg" rows="4" required></textarea>
        </div>

        <button type="submit" class="btn btn-primary w-100">Submit</button>
    </form>

                </div>
            
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<jsp:include page="../common/admin_footer.jsp" />
</body>
</html>
