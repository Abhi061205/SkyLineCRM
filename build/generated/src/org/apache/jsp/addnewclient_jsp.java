package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class addnewclient_jsp extends org.apache.jasper.runtime.HttpJspBase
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

      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <link rel=\"stylesheet\" href=\"https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css\">\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js\"></script>\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js\"></script>\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js\"></script>\n");
      out.write("   \n");
      out.write("  <link rel=\"stylesheet\"  href=\"header.css\">\n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("        \n");
      out.write("          <ul>\n");
      out.write("            <li><a href=\"#\"><span class=\"brandname\">Client Form</span></a></li>\n");
      out.write("            <li class=\"datashift\"><a href=\"#\"class=\"btn btn-info btn-sm\">Logout</a></li>\n");
      out.write("            <li class=\"datashift\"><a href=\"#\">Welcome Vaishanavi</a></li>\n");
      out.write("        </ul>\n");
      out.write("        \n");
      out.write("    \n");
      out.write("\n");
      out.write("\n");
      out.write("\n");

    String  fname=request.getParameter("fname");
    String  lname=request.getParameter("lname");
    String  phoneno=request.getParameter("phoneno");
    String  email=request.getParameter("email");
    String  property_type=request.getParameter("property_type");
    String  client_budget=request.getParameter("client_budget");
    String  suggested_cost=request.getParameter("suggested_cost");
    String  status=request.getParameter("status");
    String  handle_by=request.getParameter("handle_by");


    
    //Database connectivity code
    
      try{
          Class.forName("com.mysql.jdbc.Driver");
          
          Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/enquiry_form_db","root","");
          
          Statement st=conn.createStatement();
          int i=st.executeUpdate("insert into newuser(FNAME,LNAME ,PHONENO ,EMAIL ,PROPERTY_TYPE,CLIENT_BUDGET,SUGGESTED_COST,STATUS,HANDLE_BY)values('"+fname+"','"+lname+"','"+phoneno+"','"+email+"','"+property_type+"','"+suggested_cost+"','"+status+"','"+handle_by+"')");
          out.println("<center>");
          out.println("<br><br><br><br><img src='pics/check.jpg' width='200'  height='200'>");
          out.println("<h3>Record Added Successfully...</h3>");
          out.println("<center>");
      
      
      
      }
      catch(Exception e)
      {
         System.out.print(e);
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
