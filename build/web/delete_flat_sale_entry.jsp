<%@ page import="java.sql.*"%>
<% 
    int idx=Integer.parseInt(request.getParameter("id"));  
    
    try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
        
        Statement st=conn.createStatement();
                
         
  int i=st.executeUpdate("delete from flat_sale_entry where flat_sale_id="+idx);

     response.sendRedirect("displaySoldOutFlat.jsp");       
    }
    catch(Exception e)
    {
        System.out.println(e);
    }
      
    
%>