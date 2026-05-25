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
       .formclass{
            width: 40%;
            padding: 20px;
            background: linear-gradient(to bottom right,purple,deeppink);
            color: white;
            margin-top: 50px;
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
        
        <div class="container mt-5">
            <h4 class="text-center">Request Raised Details</h4>
            <a href="RaiseRequestForm.jsp" class="btn btn-info btn-sm">
                <span class="fa fa-plus"></span> Add New Request 
            </a>
            <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">
                <span class="fa fa-angle-double-left"></span>  Go To Dashboard 
            </a>
            
            
            

<% 
    int idx=Integer.parseInt(request.getParameter("id"));  
    
                
                    try{
                         Class.forName("com.mysql.jdbc.Driver");
                         Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
                         Statement st=conn.createStatement();
                         
                         ResultSet rs=st.executeQuery("select * from request_raise where request_id="+idx);
                         
                         
                         while(rs.next())
                         {
                             %>
                             
                              <div class="container">
            <form name="f1" action="update_process_requestRaise.jsp" class="formclass" method="post">
                <h5 class="mb-3 text-center text-warning">Request Raise</h5>
                
                <input type="hidden" name="request_id" value="<%=rs.getInt("request_id") %>"> 
                
                <div class="form-group">
                    <label>Employee First Name</label>
                    <input type="text" name="fname" value="<%=rs.getString("fname") %>" class="form-control" > 
                </div>
                
                  <div class="form-group">
                    <label>Employee Last Name</label>
                    <input type="text" name="lname" value="<%=rs.getString("lname") %>" class="form-control"> 
                </div>
                
                  <div class="form-group">
                    <label>Phone No</label>
                    <input type="number" name="phoneno" value="value="<%=rs.getString("phoneno") %>"" class="form-control"> 
                </div>
                
                  <div class="form-group">
                    <label>Department Name</label>
                    <input type="text" name="dname" value="<%=rs.getString("dname") %>" class="form-control"> 
                </div>
                
                <div class="form-group">
                    <label>Request For </label>
                    <input type="text" name="request_for" value="<%=rs.getString("request_for") %>" class="form-control"> 
                </div>
                
                <div class="form-group">
                     <label>Request Status</label>
                     <select name="request_status" class="form-control">
                        <option value="Accepted" <%=rs.getString("request_status").equals("Accepted")?"Selected":""%> >Accepted</option>
                        <option value="On Hold" <%=rs.getString("request_status").equals("On Hold")?"Selected":""%>>On Hold</option>
                        <option value="Denied" <%=rs.getString("request_status").equals("Denied")?"Selected":""%>>Denied</option>
                        <option value="In Progress" <%=rs.getString("request_status").equals("In Progress")?"Selected":""%>>In Progress</option>
                    </select>
               
                </div>
                
                <div class="form-group">
                    <button class="btn btn-warning btn-sm" type="submit">Update Raised Request</button>
                    <button class="btn btn-warning btn-sm">Reset</button>
                </div>
               
            </form>
            
        </div>
                             
                             
                              
                             
                             <%
                             
                             
                         }
                    }
                    catch(Exception  e)
                    {
                        out.println(e);
                    }
                %>
               
                
        </div>
    </body>
</html>