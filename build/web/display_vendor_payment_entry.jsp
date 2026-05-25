<%@ page import="java.sql.*"%>

<html>
    <head>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
  <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
  
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
   <link rel="stylesheet"  href="header.css">
   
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
        
        <div class="container-fluid mt-5">
            <h4 class="text-center">Employee Payment Details</h4>
            <a href="VendorPaymentEntryForm.jsp" class="btn btn-info btn-sm">
                <span class="fa fa-plus"></span> Add New Vendor Payment 
            </a>
            <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">
                <span class="fa fa-angle-double-left"></span>  Go To Dashboard 
            </a>

            <table class="table table-bordered table-striped mt-3">
                <tr>
                    <th>SRNO</th>
                    <th>Vendor Payment ID</th>
                    <th>Payment Date</th>
                    <th>Company Name</th>
                    <th>Payment Amount</th>
                    <th>Services</th>
                    <th>Payment Modes</th>
                    <th>Payment Discription</th>
                    <th>Payment By</th>
                </tr>
                <%  
                    try{
                         Class.forName("com.mysql.jdbc.Driver");
                         Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
                         Statement st=conn.createStatement();
                         
                         ResultSet rs=st.executeQuery("select * from vendor_payment_entry order by vendor_payment_id desc");
                         
                         int x=1;
                         while(rs.next())
                         {
                             %>
                             
                            <tr>
                                 <td><%=x%></td>
                                 <td><%=rs.getInt("vendor_payment_id") %></td>
                                 <td><%=rs.getString("payment_date") %></td>
                                 <td><%=rs.getString("comp_name") %></td>
                                 <td><%=rs.getString("payment_amt") %></td>
                                 <td><%=rs.getString("services") %></td>
                                 <td><%=rs.getString("payment_mode") %></td>
                                 <td><%=rs.getString("payment_discription") %></td>
                                 <td><%=rs.getString("payment_by") %></td> 
                             </tr>
                             
                             <%
                             
                             x++;
                         }
                    }
                    catch(Exception  e)
                    {
                        out.println(e);
                    }
                %>
               
                
            </table>
            
            
        </div>
    </body>
</html>