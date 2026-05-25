<%@ page import="java.sql.*"%>


<html>
    <head>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
  <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
  
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
   <link rel="stylesheet"  href="header.css">
   
   <style>
       th{
           white-space: nowrap;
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
        
         
        
        
        
        <%
            int client_amt=0;
            int vendor_amt=0;
            int employee_amt=0;
            int petty_amt=0;
            int final_cost=0;
            
            try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
        
        Statement st=conn.createStatement();
        
        ResultSet rs=st.executeQuery("select sum(purchased_cost) 'client_amt' from flat_sale_entry");
        
         if (rs.next())
         {
        client_amt = rs.getInt("client_amt");
          }
         
         ResultSet rsv=st.executeQuery("select sum(payment_amt) 'vendor_amt' from vendor_payment_entry");
        
         if (rsv.next())
         {
            vendor_amt = rsv.getInt("vendor_amt");
          }
         
         ResultSet rsemp=st.executeQuery("select sum(total_payment) 'employee_amt' from employee_payment_entry");
        
         if (rsemp.next())
         {
            employee_amt = rsemp.getInt("employee_amt");
          }
         
          ResultSet rspetty=st.executeQuery("select sum(final_bill_amt) 'petty_amt' from petty_cash_entry");
        
         if (rspetty.next())
         {
            petty_amt=rspetty.getInt("petty_amt");
          }
         
         //toal
         final_cost=client_amt-(vendor_amt+employee_amt+petty_amt);
         
                
         }
            catch(Exception e)
            {
                out.println(e);
            }
        
        %>
        
        
        <div class="container-fluid">
           
                    
            <h2 class="text-center mt-3">
                Day Book Account & Finance Details
            </h2>

            
            
            <div class="row mt-5 text-center">
                
                <div class="col-md-3"> 
                    <div class="card">
                        <div class="card-header bg-info text-white">
                            <h3> <span class="fa fa-angle-double-down"></span> Client Payment</h3>
                        </div>
                        <div class="card-body">
                            <img src="pics/clientpay.jpg" width="100%">
                        </div>
                        <div class="card-Footer">
                            <h3> &#8377 <%=client_amt%> /- </h3>
                        </div>

                    </div>   <!--end of 1st card--->
                      
                </div>
                <div class="col-md-3"> 
                 <div class="card">
                        <div class="card-header bg-info text-white">
                            <h3> <span class="fa fa-angle-double-down"></span> Vendor Payment</h3>
                        </div>
                        <div class="card-body">
                            <img src="pics/clientpay.jpg" width="100%">
                        </div>
                        <div class="card-Footer">
                            <h3> &#8377 <%=vendor_amt%> /- </h3>
                        </div>

                    </div>   <!--end of 2nd card--->
                </div>    
                <div class="col-md-3">
                     <div class="card">
                        <div class="card-header bg-info text-white">
                            <h3> <span class="fa fa-angle-double-down"></span> Employee Payment</h3>
                        </div>
                        <div class="card-body">
                            <img src="pics/clientpay.jpg" width="100%">
                        </div>
                        <div class="card-Footer">
                            <h3> &#8377 <%=employee_amt%> /- </h3>
                        </div>

                    </div>   <!--end of 3rd card--->
              
                </div>
                
                <div class="col-md-3">
                     <div class="card">
                        <div class="card-header bg-info text-white">
                            <h3> <span class="fa fa-angle-double-down"></span> Petty Cash Payment</h3>
                        </div>
                        <div class="card-body">
                            <img src="pics/clientpay.jpg" width="100%">
                        </div>
                        <div class="card-Footer">
                            <h3> &#8377 <%=petty_amt%> /- </h3>
                        </div>

                    </div>   <!--end of 4th card--->
                </div>
                
                
            </div>    <!---end of row--->
            
            <div class="row mt-3 text-center">
                <div class="col-md-3"></div>
                   
                <div class="col-md-6">
                     <div class="card">
                        <div class="card-header bg-info text-white">
                            <h3> <span class="fa fa-angle-double-down"></span> Final Amount</h3>
                        </div>
                         
                         
                        <div class="card-footer">
                            <h3> &#8377 <%=final_cost%> /- </h3>
                        </div>

                    </div>
                </div>    
                <div class="col-md-2"></div>
                
            </div>    <!---end of row--->
            
            
        </div>        <!---end of container--->
        
        
        
        
    </body>
    