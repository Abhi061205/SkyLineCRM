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
        
        <div class="container-fluid mt-5">
            <h4 class="text-center">Display Flat Sold Out</h4>
            <a href="FlatSaleEntryForm.jsp" class="btn btn-info btn-sm">
                <span class="fa fa-plus"></span> New Flat Entry 
            </a>
            <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">
                <span class="fa fa-angle-double-left"></span>  Go To Dashboard 
            </a>

            <table class="table table-bordered table-striped mt-3">
                <tr>
                    <th>SRNO</th>
                    <th>Flat Sale ID</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Phone Number</th>
                    <th>Email ID</th>
                    <th>Property Type</th>
                    <th>Flat Sale Amt</th>
                    <th>Booking Amount paid</th>
                    <th>Purchased Cost</th>
                    <th>Handle By</th>
                    <th colspan="2" class="text-center">Action</th>
                </tr>
                <%  
                    try{
                         Class.forName("com.mysql.jdbc.Driver");
                         Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
                         Statement st=conn.createStatement();
                         
                         ResultSet rs=st.executeQuery("select * from flat_sale_entry order by flat_sale_id desc");
                         
                         int x=1;
                         while(rs.next())
                         {
                             %>
                             
                            <tr>
                                 <td><%=x%></td>
                                 <td><%=rs.getInt("flat_sale_id") %></td>
                                 <td><%=rs.getString("fname") %></td>
                                 <td><%=rs.getString("lname") %></td>
                                 <td><%=rs.getString("phoneno") %></td>
                                 <td><%=rs.getString("email") %></td>
                                 <td><%=rs.getString("property_type") %></td>
                                 <td><%=rs.getInt("flat_sale_amt") %></td>
                                 <td><%=rs.getInt("booking_amt_paid") %></td>
                                 <td><%=rs.getInt("purchased_cost") %></td>
                                 <td><%=rs.getString("handled_by") %></td>
                                
                               <td> 
                                <a class="btn btn-danger" href="delete_flat_sale_entry.jsp?id=<%=rs.getInt("flat_sale_id")%>" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure to delete Data ?')">
                                     <span class="fa fa-trash"></span> Delete
                                </a>
                              </td>
                              
                               <td> 
                                <a class="btn btn-success" href="update_flat_sale_entry.jsp?id=<%=rs.getInt("flat_sale_id")%>" class="btn btn-sm btn-success">
                                     <span class="fa fa-pencil"></span> Update
                                </a>
                              </td>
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