package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class addnewClientEnquiry_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");

    String  fname=request.getParameter("fname");
    String  lname=request.getParameter("lname");
    String  phoneno=request.getParameter("phoneno");
    String  emailid=request.getParameter("emailid");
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
    

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<center>\n");
      out.write("    <a href=\"ClientEnquiryForm.html\" class=\"btn btn-info btn-sm\">Login</a>\n");
      out.write("    <a href=\"emp_dashboard.jsp\" class=\"btn btn-info btn-sm\">Go To Dashboard</a>\n");
      out.write("</center>\n");
      out.write("    \n");
      out.write("    \n");
      out.write("    </body>\n");
      out.write("</html>");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
