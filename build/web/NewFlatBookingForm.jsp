<html>
    <head> 
        
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
  <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
   
    
    <style>
        .formclass{
            width: 40%;
            padding: 20px;
            background: linear-gradient(to bottom right,purple,deeppink);
            color: white;
            margin-top: 50px;
        }
    </style>
    </head>
    
    <link rel="stylesheet"  href="header.css">
    
    <body>
        
        <ul>
            <li><a href="#"><span class="brandname">SkyLine CRM</span></a></li>
            <li class="datashift"><a href="Logout.jsp"class="btn btn-info btn-sm">Logout</a></li>
            <%
                String ses_name=(String)session.getAttribute("session_name");
                
                String final_name=ses_name.toUpperCase();
             %>
            <li class="datashift"><a href="#">Welcome <% out.print(final_name);%></a></li>
        </ul>
        
        <div class="container">
            <form name="f1" action="addNewFlatBookingForm.jsp" class="formclass" method="post">
                <h5 class="mb-3 text-center text-warning"> New Flat Booking Form </h5>
                
                <div class="row form-group">
                    <div class="col-sm-6">
                         <label>First Name</label>
                         <input type="text" name="fname" class="form-control"> 
                    </div>
                    
                    <div class="col-sm-6">
                        <label>Last Name</label>
                        <input type="text" name="lname" class="form-control"> 
                    </div>
                </div>   <!--end of 1st row--->
                
                  <div class="row form-group">
                    <div class="col-sm-6">
                         <label>Phone No</label>
                         <input type="text" name="phoneno" class="form-control"> 
                    </div>
                    
                    <div class="col-sm-6">
                        <label>Email ID</label>
                        <input type="text" name="email" class="form-control"> 
                    </div>
                </div>   <!--end of 2nd row--->
                
                   
                
               <div class="form-group">
                    <label>Property Type</label>
                    <select name="property_type" class="form-control">
                        <option value="1-BHK">1-BHK</option>
                        <option value="2-BHk ">2-BHK</option>
                          <option value="3-BHK">3-BHK</option>
                          <option value="Bunglow">Bunglow</option>
                    </select>
                </div>
                
                
                 <div class="row form-group">
                    <div class="col-sm-6">
                         <label>Booking Amount</label>
                         <input type="text" name="booking_amt" class="form-control"> 
                    </div>
                    
                    <div class="col-sm-6">
                        <label>Booking Date</label>
                        <input type="date" name="booking_date" class="form-control"> 
                    </div>
                </div>   <!--end of 2nd row--->
                
                
                <div class="form-group">
                    <label>Payment By</label>
                    <input type="radio" name="payby" value="NetBanking" > Net Banking                          
                    <input type="radio" name="payby" value="UPI" > UPI
                    <input type="radio" name="payby" value="Cheque"> Cheque
                    <input type="radio" name="payby" value="Cash"> Cash
                    
                </div>
                
                  <div class="form-group">
                    <label>Handled By</label>
                    <input type="text" name="handled_by" class="form-control"> 
                </div>
                
                <div class="form-group">
                    <button class="btn btn-warning btn-sm" type="submit">Submit</button>
                    <button class="btn btn-warning btn-sm" type="reset">Reset</button>
                </div>
               
            </form>
            
        </div>
    </body>
</html>