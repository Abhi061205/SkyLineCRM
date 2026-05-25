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
            <h4 class="text-center">Request Raised Details</h4>
            <a href="RaiseRequestForm.jsp" class="btn btn-info btn-sm">
                <span class="fa fa-plus"></span> Add New Request 
            </a>
            <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">
                <span class="fa fa-angle-double-left"></span>  Go To Dashboard 
            </a>

            <table class="table table-bordered table-striped mt-3">
                <tr>
                    <th>SR</th>
                    <th>Request ID</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Phone no</th>
                    <th>Department Name</th>
                    <th>Request Description</th>
                    <th>Request Status</th>
                    <th colspan="2" class="text-center"> Action </th>
                </tr>
                <%  
                    try{
                         Class.forName("com.mysql.jdbc.Driver");
                         Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
                         Statement st=conn.createStatement();
                         
                         ResultSet rs=st.executeQuery("select * from request_raise order by created desc");
                         
                         int x=1;
                         while(rs.next())
                         {
                             %>
                             
                            <tr>
                                 <td><%=x%></td>
                                 <td><%=rs.getInt("request_id")%></td>
                                 <td><%=rs.getString("fname") %></td>
                                 <td><%=rs.getString("lname") %></td>
                                 <td><%=rs.getString("phoneno") %></td>
                                 <td><%=rs.getString("dname") %></td>
                                 <td><%=rs.getString("request_for") %></td>
                                 
                                 <%
                                 if(rs.getString("request_status").equals("Accepted"))
                                 {
                                     %>
                                     
                                     <td bgcolor="limegreen" class="text-white text-center"><%=rs.getString("request_status") %></td>
                                     
                                     <%
                                 }
                                 else
                                 {
                                     %>
                                     
                                     <td>
                            <marquee scrolldelay="100">
                                     <font color="red">
                                        <%=rs.getString("request_status") %>
                                     </font>
                            </marquee>
                                 </td>
                                     
                                     <%
                                 }
                                
                                 
                                 %>
                                 
                                 
                                 <td>
                                     <a href="update_request.jsp?id=<%=rs.getInt("request_id")%>" class="btn btn-sm btn-success">
                                         <span class="fa fa-pencil"></span> Update
                                     </a>
                                 </td>
                                 
                                  <td>
                                     <a href="delete_request.jsp?id=<%=rs.getInt("request_id")%>" class="btn btn-sm btn-danger">
                                         <span class="fa fa-pencil"></span> Delete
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