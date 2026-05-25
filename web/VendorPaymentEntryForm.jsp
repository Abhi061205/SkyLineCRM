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
            <form name="f1" action="addNewVendorPaymentEntry.jsp" class="formclass" method="post">
                <h5 class="mt-3 text-center text-warning"> New Employee Payment Entry Form </h5>
                
                <div class="row form-group">
                    <div class="col-sm-6">
                         <label>Payment Date</label>
                         <input type="date" name="payment_date" class="form-control"> 
                    </div>
                    
                    <div class="col-sm-6">
                        <label>Company Name</label>
                        <input type="text" name="comp_name" class="form-control"> 
                    </div>
                </div>   <!--end of 1st row--->
                
                  <div class="row form-group">
                    <div class="col-sm-6">
                        <label>Payment Amount</label>
                         <input type="text" name="payment_amt" class="form-control"> 
                    </div>
                    
                      <div class="col-sm-6">
                    <label>Services</label>
                    <select name="services" class="form-control">
                          <option value="IT">IT</option>
                          <option value="Comp">Computer</option>
                          <option value="Marketing">Marketing</option>
                          <option value="Salesmane">Salesman</option>
                    </select>
                      </div>
                </div>   <!--end of 2nd row--->
                
                
                <div class="form-group">
                    <label>Payment Modes</label> 
                    <br>
                    <input type="radio" name="payment_mode" value="NetBanking Payment" > Net Banking Payment                     
                    <input type="radio" name="payment_mode" value="Cheque" > Cheque Payment <br>
                    <input type="radio" name="payment_mode" value="UPI"> UPI Payment 
                </div>
                
                 <div class="form-group">
                    <label>Payment Discription</label>
                    <input type="text" name="payment_discription" class="form-control"> 
                </div>
                
                 <div class="form-group">
                    <label>Payment By</label>
                    <input type="text" name="payment_by" class="form-control"> 
                </div>
                
               
                
                <div class="form-group">
                    <button class="btn btn-warning btn-sm" type="submit">Submit</button>
                    <button class="btn btn-warning btn-sm" type="reset">Cancel</button>
                </div>
               
            </form>
            
        </div>
    </body>
</html>