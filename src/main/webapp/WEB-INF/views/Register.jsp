99<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>WorldYatra !</title>
        <jsp:include page="common/mylinks.jsp"></jsp:include>
        <style>
        

        input{
        
        padding:6px;
        margin-bottom:10px;
        }
        .form-cont{
        display: flex;
        flex-direction:column;
        gap:15px
        }
        .red{
        color:red;
        }
        
.form-bg {
    background-image: url('resources/images/destination.avif');
    background-size: cover;
    background-repeat: no-repeat;
    background-position: center;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
}

.reg-form {
    max-width: 650px;
    width: 100%;
    padding: 40px;
    background-color: #fff;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
}
        
        </style>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>

$(document).ready(function() {
	  $('#btnRefresh').click(function () {
	    // Generate a unique timestamp to prevent caching
	    

	    // Send a GET request (optional, just to simulate an AJAX call if needed)
	    $.get("CaptchaGenerator", null, function(data) {
	      // Update the captcha image source with a unique query string
	      $('#capt').attr("src", "CaptchaGenerator");
	    });
	  });
	});

</script>        
    </head>
    <body>
       
        
        <div class="container-fluid">
        <jsp:include page="common/General_header.jsp"></jsp:include>
        
        
        <h1 class="bg text-center mb-4">Hello Welcome to  <span class="sp text-warning">Register Page !!</span></h1>
        
        <!-- Fullscreen Background with Centered Form -->
<div class="form-bg d-flex justify-content-center align-items-center">

    <!-- Centered Form Container -->
    <div class="reg-form">

    <!-- Your entire form code here -->
      <div class="form-cont">
    <h2 class="text-center" style="font-size:50px;">Register Here</h2>
    <%
    if (request.getAttribute("msg") != null) {
        String result = request.getAttribute("msg").toString();
    %>
        <p class="text-center red text-danger h5"><%= result %></p>
    <%
    }
    %>
    <hr>

    <form action="submitEnquiry" method="post" class="rounded" enctype="multipart/form-data">
        
        <div class="mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" class="form-control" name="name" placeholder="Your full name" required>
        </div>

       
        <div class="mb-3">
            <label class="form-label">Email Address</label>
            <input type="email" class="form-control" name="email" placeholder="you@example.com" required>
        </div>

       
        <div class="mb-3">
            <label class="form-label">Gender</label><br>
            <div class="form-check form-check-inline">
                <input type="radio" class="form-check-input" name="gender" id="male" value="Male" required>
                <label class="form-check-label" for="male">Male</label>
            </div>
            <div class="form-check form-check-inline">
                <input type="radio" class="form-check-input" name="gender" id="female" value="Female">
                <label class="form-check-label" for="female">Female</label>
            </div>
            <div class="form-check form-check-inline">
                <input type="radio" class="form-check-input" name="gender" id="other" value="Other">
                <label class="form-check-label" for="other">Other</label>
            </div>
        </div>

       
        <div class="mb-3">
            <label class="form-label">Phone Number</label>
            <input type="number" class="form-control" name="mobno" placeholder="10-digit mobile number" pattern="[0-9]{10}" required>
        </div>

        <!-- Address -->
        <div class="mb-3">
            <label class="form-label">Address</label>
            <input type="text" class="form-control" name="address" placeholder="Enter Your Address" required>
        </div>

        
        <div class="mb-3">
            <label class="form-label">Select Your State</label>
            <select class="form-select" name="state" required>
                <option value="">-- Select State --</option>
                <option value="Andhra Pradesh">Andhra Pradesh</option>
                <option value="Arunachal Pradesh">Arunachal Pradesh</option>
                <option value="Assam">Assam</option>
                <option value="Bihar">Bihar</option>
                <option value="Chhattisgarh">Chhattisgarh</option>
                <option value="Goa">Goa</option>
                <option value="Gujarat">Gujarat</option>
                <option value="Haryana">Haryana</option>
                <option value="Himachal Pradesh">Himachal Pradesh</option>
                <option value="Jharkhand">Jharkhand</option>
                <option value="Karnataka">Karnataka</option>
                <option value="Kerala">Kerala</option>
                <option value="Madhya Pradesh">Madhya Pradesh</option>
                <option value="Maharashtra">Maharashtra</option>
                <option value="Manipur">Manipur</option>
                <option value="Meghalaya">Meghalaya</option>
                <option value="Mizoram">Mizoram</option>
                <option value="Nagaland">Nagaland</option>
                <option value="Odisha">Odisha</option>
                <option value="Punjab">Punjab</option>
                <option value="Rajasthan">Rajasthan</option>
                <option value="Sikkim">Sikkim</option>
                <option value="Tamil Nadu">Tamil Nadu</option>
                <option value="Telangana">Telangana</option>
                <option value="Tripura">Tripura</option>
                <option value="Uttar Pradesh">Uttar Pradesh</option>
                <option value="Uttarakhand">Uttarakhand</option>
                <option value="West Bengal">West Bengal</option>
            </select>
        </div>

        <!-- Pin Code -->
        <div class="mb-3">
            <label class="form-label">Pin Code</label>
            <input type="number" class="form-control" name="pin" required>
        </div>

        <!-- Frequency -->
        <div class="mb-3">
            <label class="form-label">How Frequently You Plan a Trip in a Year</label>
            <select class="form-select" name="frequency" required>
                <option value="">-- Select Tours --</option>
                <option value="1 Tour">1 Tour</option>
                <option value="1 to 2 Tour">1 to 2 Tour</option>
                <option value="2 to 3 Tour">2 to 3 Tour</option>
                <option value="4 to 5 Tour">4 to 5 Tour</option>
                <option value="5 to 10 Tour">5 to 10 Tour</option>
                <option value="More than 10">More than 10</option>
            </select>
        </div>

       
        <div class="mb-3">
            <label class="form-label">Your Favourite Location</label>
            <select class="form-select" name="location" required>
                <option value="">-- Select Favourite Location --</option>
                <option value="Valley">Valley</option>
                <option value="Cold Places">Cold Places</option>
                <option value="Waterfalls">Waterfalls</option>
                <option value="Historical Places">Historical Places</option>
                <option value="Holy Places">Holy Places</option>
                <option value="Natural Views">Natural Views</option>
            </select>
        </div>

        <!-- Upload Photo -->
        <div class="mb-3">
            <label class="form-label">Upload Your Photo</label>
            <input type="file" class="form-control" name="userphoto" required>
        </div>

        <!-- Password -->
        <div class="mb-3">
            <label class="form-label">Create Password</label>
            <input type="password" class="form-control" name="Pass" placeholder="Enter Password" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Confirm Password</label>
            <input type="password" class="form-control" name="ConfPass" placeholder="Confirm Password" required>
        </div>

        <!-- Captcha -->
        <div class="mb-3">
            <label class="form-label">Captcha Code</label>
            <div class="d-flex align-items-center">
                <img src="CaptchaGenerator" id="capt" width="140px" height="35px" class="me-2">
                <i class="bi bi-arrow-clockwise" id="btnRefresh" style="color:navy; font-size:25px; cursor:pointer;"></i>
            </div>
            <input type="text" class="form-control mt-2" name="captcha" placeholder="Enter captcha code here" required>
        </div>

        <!-- Submit Button -->
        <div class="d-grid mt-4">
            <button type="submit" class="btn btn-warning btn-lg" name="Register">Register</button>
        </div>
    </form>
</div>
    
  </div>
  </div>
  

        
            
       
        
        
        <jsp:include page="common/General_footer.jsp"></jsp:include>
       </div>
   </body>
</html>
