<html>
    <head>
        
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
  <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
  
  <link rel="stylesheet"  href="header.css">
  
  <style>
      body{
          background-image: url("pics/skyscraper.jpg");
          background-repeat: no-repeat;
          background-size: cover;  
      }
      .cardbox{
          background: rgba(0,0,0,0.4);
          
      }
      ul{
           background: rgba(0,0,0,0.4);
           padding: 10px;
      }
     
      
  </style>
    </head>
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
          
             <h4 class="text-center mt-5">Employee Dashboard</h4>
            <div class="row mt-5 text-center">
                <div class="col-md-3">
                    <a href="ClientEnquiryForm.jsp">  
                    <div class="card cardbox p-3">
                        CLIENT ENQUIRY 
                    </div>
                    </a>
                </div>
                
                 <div class="col-md-3">
                     <a href="display_all_enquires.jsp">
                    <div class="card cardbox p-3">
                        ALL ENQUIRY FORMS
                    </div>
                    </a>
                </div>
                
                 <div class="col-md-3">
                     <a href="DisplayFollowUp.jsp">
                    <div class="card cardbox p-3">
                         FOLLOW UP DETAILS
                    </div>
                    </a>
                </div>
                
              <div class="col-md-3">
                   <a href="DisplayLead.jsp">
                        <div class="card cardbox p-3">
                             CLIENT LEAD DETAILS 
                        </div>
                    </a>
                </div>
                
            </div>    <!--end of 1St row--------->
            
             <div class="row mt-5 text-center">
                <div class="col-md-3">
                    <a href="NewFlatBookingForm.jsp"> 
                    <div class="card p-3 cardbox ">
                        NEW BOOKING
                    </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="display_flat_booking.jsp">  
                    <div class="card p-3 cardbox">
                        BOOKED FLATS 
                    </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="FlatSaleEntryForm.jsp">
                     <div class="card p-3 cardbox"> 
                         FLAT SALE ENTRY
                     </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="displaySoldOutFlat.jsp">
                     <div class="card p-3 cardbox"> 
                            SOLD OUT FLATS 
                        </div>
                    </a>
                    </div>      
            </div>    <!--end of 2nd row--------->
            
            
            
             <div class="row mt-5 text-center">
                <div class="col-md-3">
                    <a href="PettyCashEntryForm.jsp">
                    <div class="card p-3 cardbox "> 
                        PETTY CASH ENTRY
                    </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="displayPettyCashEntry.jsp">
                    <div class="card p-3 cardbox"> 
                        DISPLAY PETTY CASH
                    </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="EmployeePaymentEntryForm.jsp">
                     <div class="card p-3 cardbox"> 
                         EMP PAYMENT FORM 
                     </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="display_emp_payment_entry.jsp">
                     <div class="card p-3 cardbox">
                         DISPLAY EMP PAY
                     </div>
                    </a>
                </div>
                
            </div>    <!--end of 3rd row--------->
            
            <div class="row mt-5 text-center">
                <div class="col-md-3">
                    <a href="RaiseRequestForm.jsp">
                    <div class="card p-3 cardbox "> 
                        REQUEST RAISE 
                    </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="display_request_raise.jsp">
                    <div class="card p-3 cardbox">
                        DISPLAY REQUEST
                    </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="VendorPaymentEntryForm.jsp">
                     <div class="card p-3 cardbox">
                         VENDOR PAYMENT 
                     </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="display_vendor_payment_entry.jsp">
                     <div class="card p-3 cardbox"> 
                         DISPLAY VENDOR PAY
                     </div>
                    </a>
                </div>
                
            </div>    <!--end of 4th row--------->
            
            
        </div>       <!----end of container----->
    </body>
</html>