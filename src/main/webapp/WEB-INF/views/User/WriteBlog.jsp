<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Write a Travel Blog</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f8fb;
        }
        .blog-form {
            max-width: 800px;
            margin: 40px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
<jsp:include page="../common/user_header.jsp"></jsp:include>
    <div class="container blog-form">
    
        <h2 class="mb-4 text-center">Write Your Travel Blog</h2>
        <%
    if (request.getAttribute("msg") != null) {
        String result = request.getAttribute("msg").toString();
    %>
        <p class="text-center bg-light text-success h5"><%= result %></p>
    <%
    }
    %>
        <form action="../User/saveBlog" method="post" enctype="multipart/form-data">
            
            <div class="mb-3">
                <label for="location" class="form-label">Location / City of Travel</label>
                <input type="text" class="form-control" id="location" name="location" required>
            </div>

            <div class="mb-3">
                <label for="date" class="form-label">Date of Travel</label>
                <input type="date" class="form-control" id="date" name="traveldate" required>
            </div>

            <div class="mb-3">
                <label for="title" class="form-label">Title of Blog</label>
                <input type="text" class="form-control" id="title" name="title" required>
            </div>

            <div class="mb-3">
                <label for="content" class="form-label">Write Your Blog Here</label>
                <textarea class="form-control" id="content" name="content" rows="8" placeholder="Share your travel experience..." required></textarea>
            </div>

            <div class="mb-3">
                <label for="photos" class="form-label">Upload Photos</label>
                <input class="form-control" type="file" id="photos" name="travel_pic" multiple accept="image/*">
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-primary">Save Blog</button>
            </div>
        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <jsp:include page="../common/admin_footer.jsp"></jsp:include>
</body>
</html>
