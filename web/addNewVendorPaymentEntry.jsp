<%@ page import="java.sql.*"%>


<%
    String  payment_date=request.getParameter("payment_date");
    String  comp_name=request.getParameter("comp_name");
    String  payment_amt=request.getParameter("payment_amt");
    String  services=request.getParameter("services");
    String  payment_mode=request.getParameter("payment_mode");
    String  payment_description=request.getParameter("payment_discription");
    String  payment_by=request.getParameter("payment_by");
   
    //Database connectivity code
    
      try{
          Class.forName("com.mysql.jdbc.Driver");
          
          Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
          
          Statement st=conn.createStatement();
          
          int i=st.executeUpdate("insert into vendor_payment_entry(PAYMENT_DATE,COMP_NAME ,PAYMENT_AMT ,SERVICES ,PAYMENT_MODE,PAYMENT_DISCRIPTION,PAYMENT_BY)values('"+payment_date+"','"+comp_name+"','"+payment_amt+"','"+services+"','"+payment_mode+"','"+payment_description+"','"+payment_by+"')");
          response.sendRedirect("display_vendor_payment_entry.jsp");
      
      
      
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