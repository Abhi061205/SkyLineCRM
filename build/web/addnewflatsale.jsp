<%@ page import="java.sql.*"%>


<%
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
          
          int i=st.executeUpdate("insert into flat_sale_entry(FNAME,LNAME ,PHONENO ,EMAIL ,PROPERTY_TYPE,FLAT_SALE_AMT,BOOKING_AMT_PAID,PURCHASED_COST,HANDLED_BY)values('"+fname+"','"+lname+"','"+phoneno+"','"+email+"','"+property_type+"','"+flat_sale_amt+"','"+booking_amt_paid+"','"+purchased_cost+"','"+handled_by+"')");
          response.sendRedirect("displaySoldOutFlat.jsp");
      
      
      
      }
      catch(Exception e)
      {
         out.print(e);
      }
    
%>


<center>
    <a href="FlatSaleEntryForm.jsp" class="btn btn-info btn-sm">Login</a>
    <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">Go To Dashboard</a>
</center>
    
    
    </body>
</html>