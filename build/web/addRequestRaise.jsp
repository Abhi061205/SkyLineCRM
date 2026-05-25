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
    String  fname=request.getParameter("fname");
    String  lname=request.getParameter("lname");
    String  phoneno=request.getParameter("phoneno");
    String  dname=request.getParameter("dname");
    String  request_for=request.getParameter("request_for");
    String  request_status=request.getParameter("request_status");
    
    //Database connectivity code
    
      try{
          Class.forName("com.mysql.jdbc.Driver");
          
          Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
          
          Statement st=conn.createStatement();
          int i=st.executeUpdate("insert into request_raise(FNAME,LNAME ,PHONENO ,DNAME ,REQUEST_FOR ,REQUEST_STATUS)values('"+fname+"','"+lname+"','"+phoneno+"','"+dname+"','"+request_for+"','"+request_status+"')");
          out.println("<center>");
          out.println("<br><br><br><br><img src='pics/check.jpg' width='200'  height='200'>");
          out.println("<h3>Request Raise Successfully...</h3>");
          out.println("<center>");
      
      
      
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