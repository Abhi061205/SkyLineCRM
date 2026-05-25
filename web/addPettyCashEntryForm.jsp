<%@ page import="java.sql.*"%>


<%
    String  purchase_date=request.getParameter("purchase_date");
    String  pname=request.getParameter("pname");
    String  purchase_rate=request.getParameter("purchase_rate");
    String  purchase_quantity=request.getParameter("purchase_quantity");
    String  bill_amt=request.getParameter("bill_amt");
    String  gst_amt=request.getParameter("gst_amt");
    String  final_bill_amt=request.getParameter("final_bill_amt");



    
      try{
          Class.forName("com.mysql.jdbc.Driver");
          
          Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
          
          Statement st=conn.createStatement();
          
          int i=st.executeUpdate("insert into petty_cash_entry(PURCHASE_DATE,PNAME ,PURCHASE_RATE ,PURCHASE_QUANTITY ,BILL_AMT,GST_AMT,FINAL_BILL_AMT)values('"+purchase_date+"','"+pname+"','"+purchase_rate+"','"+purchase_quantity+"','"+bill_amt+"','"+gst_amt+"','"+final_bill_amt+"')");
          response.sendRedirect("displayPettyCashEntry.jsp");
      
      
      
      }
      catch(Exception e)
      {
         out.print(e);
      }
    
%>


<center>
    <a href="NewFlatBookingForm.jsp" class="btn btn-info btn-sm">Login</a>
    <a href="emp_dashboard.jsp" class="btn btn-info btn-sm">Go To Dashboard</a>
</center>
    
    
    </body>
</html>