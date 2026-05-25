<html>
    <head>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
  <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
   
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
        
    

<%@ page import="java.sql.*"%>

<%
    int fetched_id=Integer.parseInt(request.getParameter("request_id"));
    
    String  fname=request.getParameter("fname");
    String  lname=request.getParameter("lname");
    String  phoneno=request.getParameter("phoneno");
    String  email=request.getParameter("email");
    String  property_type=request.getParameter("property_type");
    String  flat_sale_amt=request.getParameter("flat_sale_amt");
    String  booking_amt_paid=request.getParameter("booking_amt_paid");
    String  purchased_cost=request.getParameter("purchased_cost");
    String  handled_by=request.getParameter("handled_by");

    
    //Database connectivity code
    
      try{
          Class.forName("com.mysql.jdbc.Driver");
          
          Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
          
          Statement st=conn.createStatement();
          int i=st.executeUpdate("update flat_sale_entry set request_status='"+request_status+"' where request_id='"+fetched_id+"'  ");
          
          response.sendRedirect("display_request_raise_admin.jsp");
      
      
      
      }
      catch(Exception e)
      {
         System.out.print(e);
      }
    
%>


<center>
   
    <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">
        Go To Dashboard
    </a>
</center>
    
    
    </body>
</html>