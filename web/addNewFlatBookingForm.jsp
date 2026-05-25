<%@ page import="java.sql.*"%>


<%
    String  fname=request.getParameter("fname");
    String  lname=request.getParameter("lname");
    String  phoneno=request.getParameter("phoneno");
    String  emailid=request.getParameter("email");
    String  property_type=request.getParameter("property_type");
    String  Booking_amt=request.getParameter("booking_amt");
    String  Booking_date=request.getParameter("booking_date");
    String  pay_by=request.getParameter("payby");
    String  handled_by=request.getParameter("handled_by");


//BOOKING_ID FIRST_NAME LAST_NAME PHONENO EMAIL PROPERTY_TYPE BOOKING_AMT BOOKING_DATE PAY_BY HANDLED_BY CREATED     
    //Database connectivity code
    
      try{
          Class.forName("com.mysql.jdbc.Driver");
          
          Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
          
          Statement st=conn.createStatement();
          
          int i=st.executeUpdate("insert into newflatbooking(FNAME,LNAME ,PHONENO ,EMAILID ,PROPERTY_TYPE,BOOKING_AMT,BOOKING_DATE,PAY_BY,HANDLED_BY)values('"+fname+"','"+lname+"','"+phoneno+"','"+emailid+"','"+property_type+"','"+Booking_amt+"','"+Booking_date+"','"+pay_by+"','"+handled_by+"')");
          response.sendRedirect("display_flat_booking.jsp");
      
      
      
      }
      catch(Exception e)
      {
         out.print(e);
      }
    
%>


<center>
    <a href="NewFlatBookingForm.html" class="btn btn-info btn-sm">Login</a>
    <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">Go To Dashboard</a>
</center>
    
    
    </body>
</html>