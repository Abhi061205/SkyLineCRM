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
            <h4 class="text-center">Display Petty Cash Entry</h4>
            <a href="PettyCashEntryForm.jsp" class="btn btn-info btn-sm">
                <span class="fa fa-plus"></span> Petty Cash Entry 
            </a>
            <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">
                <span class="fa fa-angle-double-left"></span>  Go To Dashboard 
            </a>

            <table class="table table-bordered table-striped mt-3">
                <tr>
                    <th>SRNO</th>
                    <th>Petty Cash ID</th>
                    <th>Purchase Date</th>
                    <th>Product Name</th>
                    <th>Purchase Rate</th>
                    <th>Purchase quantity</th>
                    <th>Bill Amount</th>
                    <th>Gst Amount</th>
                    <th>Final Bill Amount</th>
                    <th colspan="2" class="text-center">Action</th>
                </tr>
                <%  
                    try{
                         Class.forName("com.mysql.jdbc.Driver");
                         Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
                         Statement st=conn.createStatement();
                         
                         ResultSet rs=st.executeQuery("select * from petty_cash_entry order by petty_cash_id desc");
                         
                         int x=1;
                         while(rs.next())
                         {
                             %>
                             
                            <tr>
                                 <td><%=x%></td>
                                 <td><%=rs.getInt("petty_cash_id") %></td>
                                 <td><%=rs.getString("purchase_date") %></td>
                                 <td><%=rs.getString("pname") %></td>
                                 <td><%=rs.getString("purchase_rate") %></td>
                                 <td><%=rs.getString("purchase_quantity") %></td>
                                 <td><%=rs.getString("bill_amt") %></td>
                                 <td><%=rs.getString("gst_amt") %></td>
                                 <td><%=rs.getString("final_bill_amt") %></td>
                                
                               <td> 
                                <a class="btn btn-danger" href="delete_petty_cash_entry.jsp?id=<%=rs.getInt("petty_cash_id")%>" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure to delete Data ?')">
                                     <span class="fa fa-trash"></span> Delete
                                </a>
                              </td>
                              
                               <td> 
                                <a class="btn btn-success" href="update_flat_sale_entry.jsp?id=<%=rs.getInt("petty_cash_id")%>" class="btn btn-sm btn-success">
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