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
            <form name="f1" action="addPettyCashEntryForm.jsp" class="formclass" method="post">
                <h5 class="mb-3 text-center text-warning"> Petty Cash Entry Form </h5>
                
                <div class="row form-group">
                    <div class="col-sm-6">
                         <label>Purchase Date</label>
                         <input type="date" name="purchase_date" class="form-control"> 
                    </div>
                    
                    <div class="col-sm-6">
                        <label>Product Name</label>
                        <input type="text" name="pname" class="form-control"> 
                    </div>
                </div>   <!--end of 1st row--->
                
                
                  <div class="row form-group">
                    <div class="col-sm-6">
                         <label>Purchase Rate</label>
                         <input type="text" name="purchase_rate" class="form-control"> 
                    </div>
                    
                    <div class="col-sm-6">
                        <label>Purchase Quantity</label>
                        <input type="text" name="purchase_quantity" class="form-control" onkeyup="show_bill()"> 
                    </div>
                </div>   <!--end of 2nd row--->
                
               <div class="form-group">
                    <label>Bill Amount</label>
                    <input type="text" name="bill_amt" class="form-control">
                </div>
                
                 <div class="row form-group">
                    <div class="col-sm-6">
                         <label>20% GST</label>
                         <input type="text" name="gst_amt" class="form-control"> 
                    </div>
                    
                    <div class="col-sm-6">
                        <label>Final Bill</label>
                        <input type="text" name="final_bill_amt" class="form-control"> 
                    </div>
                </div>        <!--end of 4th row--->
                
                <div class="form-group">
                    <button class="btn btn-warning btn-sm" type="submit">Submit</button>
                    <button class="btn btn-warning btn-sm" type="reset">Reset</button>
                </div>
               
            </form>
            
        </div>
    </body>
</html>