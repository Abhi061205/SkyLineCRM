<%@ page import="java.sql.*"%>


<%
    String  fname=request.getParameter("fname");
    String  lname=request.getParameter("lname");
    String  phoneno=request.getParameter("phoneno");
    String  emailid=request.getParameter("email");
    String  property_type=request.getParameter("property_type");
    String  client_budget=request.getParameter("client_budget");
    String  suggested_cost=request.getParameter("suggested_cost");
    String  status=request.getParameter("status");
    String  handled_by=request.getParameter("handled_by");


    
    //Database connectivity code
    
      try{
          Class.forName("com.mysql.jdbc.Driver");
          
          Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
          
          Statement st=conn.createStatement();
          
          int i=st.executeUpdate("insert into cllient_enquiry(FNAME,LNAME ,PHONENO ,EMAILID ,PROPErTY_TYPE,CLIENT_BUDGET,SUGGESTED_COST,STATUS,HANDLED_BY)values('"+fname+"','"+lname+"','"+phoneno+"','"+emailid+"','"+property_type+"','"+client_budget+"','"+suggested_cost+"','"+status+"','"+handled_by+"')");
          response.sendRedirect("display_all_enquires.jsp");
      
      
      
      }
      catch(Exception e)
      {
         out.print(e);
      }
    
%>


<center>
    <a href="ClientEnquiryForm.html" class="btn btn-info btn-sm">Login</a>
    <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">Go To Dashboard</a>
</center>
    
    
    </body>
</html>