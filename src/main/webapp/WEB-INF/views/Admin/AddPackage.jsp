<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Package</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f8fb;
        }
        .pform {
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
<jsp:include page="../common/admin_header.jsp"></jsp:include>
    <div class="container package-form">
    
        <h2 class="mb-4 text-center">Add Your Travel Package</h2>
        <%
    if (request.getAttribute("msg") != null) {
        String result = request.getAttribute("msg").toString();
    %>
        <p class="text-center bg-light text-success h5"><%= result %></p>
    <%
    }
    %>
        <form action="../Admin/savePackage" method="post" enctype="multipart/form-data" onsubmit="return validateDescription();">
            
            <div class="mb-3">
                <label for="location" class="form-label">Package Id</label>
                <input type="tel" class="form-control" id="location" name="pkg_id" required>
            </div>
            
            <div class="mb-3">
                <label for="title" class="form-label">Destination</label>
                <input type="text" class="form-control" id="title" name="pkg_loc" required>
            </div>
            <div class="mb-3">
                <label for="duration" class="form-label">Duration</label>
                <input type="text" class="form-control" id="duration" name="pkg_duration" placeholder="eg. 4D|3N" required>
            </div>

            <div class="mb-3">
                <label for="date" name="pkg_date" class="form-label">Price</label>
                <input type="tel" class="form-control" id="date" name="pkg_date" required>
            </div>

            

            <div class="mb-3">
                <label for="content" class="form-label">Description</label>
                <textarea class="form-control" id="content" name="pkg_desc" rows="5" placeholder="Add Package description..." required></textarea>
                <span id="descError" style="color: red; font-size: 14px;"></span>
            </div>

            <div class="mb-3">
                <label for="photos" class="form-label">Upload Photos</label>
                <input class="form-control" type="file" id="photos" name="pkg_pic" multiple accept="image/*">
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-primary">Save Blog</button>
            </div>
        </form>
    </div>
    <script>
function countWords(text) {
  return text.trim().split(/\s+/).filter(word => word.length > 0).length;
}

function validateDescription() {
  const desc = document.getElementById("content").value;
  const wordCount = countWords(desc);
  const errorSpan = document.getElementById("descError");

  if (wordCount > 35) {
    errorSpan.textContent = "Description must not exceed 35 words. Current: " + wordCount;
    return false;
  } else {
    errorSpan.textContent = "";
    return true;
  }
}
</script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <jsp:include page="../common/admin_footer.jsp"></jsp:include>
</body>
</html>
