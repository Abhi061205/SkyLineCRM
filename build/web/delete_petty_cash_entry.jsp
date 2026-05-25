<%@ page import="java.sql.*"%>
<% 
    int idx=Integer.parseInt(request.getParameter("id"));  
    
    try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
        
        Statement st=conn.createStatement();
                
         
  int i=st.executeUpdate("delete from petty_cash_entry where petty_cash_id="+idx);

     response.sendRedirect("displayPettyCashEntry.jsp");       
    }
    catch(Exception e)
    {
        out.println(e);
    }
      
    
%>