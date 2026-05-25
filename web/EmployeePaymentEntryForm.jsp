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
            margin-top: 30px;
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
            <form name="f1" action="addNewEmployeePaymentEntry.jsp" class="formclass" method="post">
                <h5 class="mt-3 text-center text-warning"> New Employee Payment Entry Form </h5>
                
                <div class="row form-group">
                    <div class="col-sm-6">
                         <label>Payment Date</label>
                         <input type="date" name="payment_date" class="form-control"> 
                    </div>
                    
                    <div class="col-sm-6">
                        <label>First Name</label>
                        <input type="text" name="fname" class="form-control"> 
                    </div>
                </div>   <!--end of 1st row--->
                
                  <div class="row form-group">
                    <div class="col-sm-6">
                         <label>Last name</label>
                         <input type="text" name="lname" class="form-control"> 
                    </div>
                    
                    <div class="col-sm-6">
                        <label>Emp wages</label>
                        <input type="text" name="wages" class="form-control"> 
                    </div>
                </div>   <!--end of 2nd row--->
                
                
                 <div class="row form-group">
                    <div class="col-sm-6">
                        <label>Emp Working Days</label>
                         <input type="text" name="wdays" class="form-control"> 
                    </div>
                    
                    <div class="col-sm-6">
                        <label>Incentive</label>
                        <input type="text" name="incentive" class="form-control"> 
                    </div>
                </div>   <!--end of 2nd row--->
                
                
                 <div class="form-group">
                    <label>Total Payment</label>
                    <input type="text" name="total_payment" class="form-control"> 
                </div>
                
                <div class="form-group">
                    <label>Payment Modes</label> <br>
                    <input type="radio" name="payby" value="NetBanking Payment" > Net Banking Payment                     
                    <input type="radio" name="payby" value="Cheque" > Cheque Payment  <br>
                    <input type="radio" name="payby" value="UPI"> UPI Payment 
                    <input type="radio" name="payby" value="Cash"> Cash Payment 
                    
                </div>
                
                 <div class="form-group">
                    <label>Payment Entry By</label>
                    <input type="text" name="payment_entry_by" class="form-control"> 
                </div>
                
               
                
                <div class="form-group">
                    <button class="btn btn-warning btn-sm" type="submit">Submit</button>
                    <button class="btn btn-warning btn-sm" type="reset">Reset</button>
                </div>
               
            </form>
            
        </div>
    </body>
</html>