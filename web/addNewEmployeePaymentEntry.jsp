<%@ page import="java.sql.*"%>


<%
    String  payment_date=request.getParameter("payment_date");
    String  fname=request.getParameter("fname");
    String  lname=request.getParameter("lname");
    String  wages=request.getParameter("wages");
    String  wdays=request.getParameter("wdays");
    String  incentive=request.getParameter("incentive");
    String  total_payment=request.getParameter("total_payment");
    String  payby=request.getParameter("payby");
    String  payment_entry_by=request.getParameter("payment_entry_by");


//BOOKING_ID FIRST_NAME LAST_NAME PHONENO EMAIL PROPERTY_TYPE BOOKING_AMT BOOKING_DATE PAY_BY HANDLED_BY CREATED     
    //Database connectivity code
    
      try{
          Class.forName("com.mysql.jdbc.Driver");
          
          Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
          
          Statement st=conn.createStatement();
          
          int i=st.executeUpdate("insert into employee_payment_entry(PAYMENT_DATE,FNAME ,LNAME ,WAGES ,WDAYS,INCENTIVE,TOTAL_PAYMENT,PAYBY,PAYMENT_ENTRY_BY)values('"+payment_date+"','"+fname+"','"+lname+"','"+wages+"','"+wdays+"','"+incentive+"','"+total_payment+"','"+payby+"','"+payment_entry_by+"')");
          response.sendRedirect("display_emp_payment_entry.jsp");
      
      
      
      }
      catch(Exception e)
      {
         out.print(e);
      }
    
%>


<center>
    <a href="EmployeePaymentEntryForm.html" class="btn btn-info btn-sm">Login</a>
    <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">Go To Dashboard</a>
</center>
    
    
    </body>
</html>