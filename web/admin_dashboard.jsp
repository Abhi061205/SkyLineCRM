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
            <li class="datashift"><a href="#">Welcome <% out.print(final_name); %></a></li>
        </ul>
        
        <div class="container">
            <h3 class="text-center mt-4 ">Welcome To Admin Dashboard</h3>
            <div class="row mt-5 text-center">
                <div class="col-md-3">
                    <a href="CreateUserForm.jsp">
                    <div class="card cardbox p-3">
                        create User
                    </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="RegisteredUser.jsp">
                    <div class="card p-3 cardbox"> 
                        Registered User
                    </div>
                    </a>
                   
                </div>
                <div class="col-md-3">
                     <a href="DisplayRegisteredUserForUpdate.jsp">
                     <div class="card p-3 cardbox"> 
                         Update user
                     </div>
                     </a>
                </div>
                
                <div class="col-md-3">
                    <a href="DisplayRegisteredUserForDelete.jsp">
                     <div class="card p-3 cardbox"> 
                         Remove User
                     </div>
                    </a>
                </div>
                
               
                
            </div>    <!--end of 1St row--------->
            
             <div class="row mt-5 text-center">
                <div class="col-md-3">
                    <a href="DisplayFollowUp.jsp">
                    <div class="card p-3 cardbox "> 
                        Follow Up
                    </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="DisplayLead.jsp">
                    <div class="card p-3 cardbox">
                        Lead
                    </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="NewFlatBookingForm.jsp">
                     <div class="card p-3 cardbox"> 
                         Flat Booking
                     </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="displaySoldOutFlat_Admin.jsp">
                     <div class="card p-3 cardbox"> 
                         Registered Client
                     </div>
                    </a>
                </div>
                
            </div>    <!--end of 2nd row--------->
            
             <div class="row mt-5 text-center">
                <div class="col-md-3">
                    <a href="Display1BHKEnquiry.jsp">
                    <div class="card p-3 cardbox "> 
                        1 BHK- Flat
                    </div>
                    </a>
                     
                </div>
                <div class="col-md-3">
                    <a href="Display2-BHKEnquiry.jsp">
                    <div class="card p-3 cardbox">
                        2 BHK- Flat
                    </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="Display3-BHKEnquiry.jsp">
                     <div class="card p-3 cardbox">
                         3 BHK- Flat
                     </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="DisplayBunglowsEnquiry.jsp">
                     <div class="card p-3 cardbox">
                         Bunglow
                     </div>
                    </a>
                </div>
                
            </div>    <!--end of 3rd row--------->
            
            <div class="row mt-5 text-center">
                <div class="col-md-3">
                    <a href="display_request_raise_admin.jsp">
                    <div class="card p-3 cardbox ">Request Raise </div>
                    </a>
                </div>
                <div class="col-md-3">
                    <a href="displayPettyCashEntry.jsp">
                    <div class="card p-3 cardbox"> 
                        Display Petty Cash
                    </div>
                </a>
                       
                </div>
                <div class="col-md-6">
                    <a href="DayBook.jsp">
                     <div class="card p-3 cardbox">
                         Day Book Account & Finance
                     </div>
                    </a>
                </div>
                
                
            </div>    <!--end of 3rd row--------->
            
            
            
        </div>
    </body>
</html>