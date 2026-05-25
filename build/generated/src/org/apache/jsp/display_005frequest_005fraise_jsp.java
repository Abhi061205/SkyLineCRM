package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class display_005frequest_005fraise_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <link rel=\"stylesheet\" href=\"https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css\">\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js\"></script>\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js\"></script>\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js\"></script>\n");
      out.write("  \n");
      out.write("  <link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css\">\n");
      out.write("   <link rel=\"stylesheet\"  href=\"header.css\">\n");
      out.write("   \n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("         <ul>\n");
      out.write("            <li><a href=\"#\"><span class=\"brandname\">SkyLine CRM</span></a></li>\n");
      out.write("            <li class=\"datashift\"><a href=\"#\"class=\"btn btn-info btn-sm\">Logout</a></li>\n");
      out.write("            <li class=\"datashift\"><a href=\"#\">Welcome Ashok</a></li>\n");
      out.write("        </ul>\n");
      out.write("        \n");
      out.write("        <div class=\"container-fluid mt-5\">\n");
      out.write("            <h4 class=\"text-center\">Request Raised Details</h4>\n");
      out.write("            <a href=\"RaiseRequestForm.jsp\" class=\"btn btn-info btn-sm\">\n");
      out.write("                <span class=\"fa fa-plus\"></span> Add New Request \n");
      out.write("            </a>\n");
      out.write("            <a href=\"emp_dashboard.jsp\" class=\"btn btn-info btn-sm\">\n");
      out.write("                <span class=\"fa fa-angle-double-left\"></span>  Go To Dashboard \n");
      out.write("            </a>\n");
      out.write("\n");
      out.write("            <table class=\"table table-bordered table-striped mt-3\">\n");
      out.write("                <tr>\n");
      out.write("                    <th>SR</th>\n");
      out.write("                    <th>Request ID</th>\n");
      out.write("                    <th>First Name</th>\n");
      out.write("                    <th>Last Name</th>\n");
      out.write("                    <th>Phone no</th>\n");
      out.write("                    <th>Department Name</th>\n");
      out.write("                    <th>Request Description</th>\n");
      out.write("                    <th>Request Status</th>\n");
      out.write("                    <th colspan=\"2\" class=\"text-center\"> Action </th>\n");
      out.write("                </tr>\n");
      out.write("                ");
  
                    try{
                         Class.forName("com.mysql.jdbc.Driver");
                         Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
                         Statement st=conn.createStatement();
                         
                         ResultSet rs=st.executeQuery("select * from request_raise order by created desc");
                         
                         int x=1;
                         while(rs.next())
                         {
                             
      out.write("\n");
      out.write("                             \n");
      out.write("                            <tr>\n");
      out.write("                                 <td>");
      out.print(x);
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getInt("request_id"));
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("fname") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("lname") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("phoneno") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("dname") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("request_for") );
      out.write("</td>\n");
      out.write("                                 \n");
      out.write("                                 ");

                                 if(rs.getString("request_status").equals("Accepted"))
                                 {
                                     
      out.write("\n");
      out.write("                                     \n");
      out.write("                                     <td bgcolor=\"limegreen\" class=\"text-white text-center\">");
      out.print(rs.getString("request_status") );
      out.write("</td>\n");
      out.write("                                     \n");
      out.write("                                     ");

                                 }
                                 else
                                 {
                                     
      out.write("\n");
      out.write("                                     \n");
      out.write("                                     <td>\n");
      out.write("                            <marquee scrolldelay=\"100\">\n");
      out.write("                                     <font color=\"red\">\n");
      out.write("                                        ");
      out.print(rs.getString("request_status") );
      out.write("\n");
      out.write("                                     </font>\n");
      out.write("                            </marquee>\n");
      out.write("                                 </td>\n");
      out.write("                                     \n");
      out.write("                                     ");

                                 }
                                
                                 
                                 
      out.write("\n");
      out.write("                                 \n");
      out.write("                                 \n");
      out.write("                                 <td>\n");
      out.write("                                     <a href=\"update_request.jsp?id=");
      out.print(rs.getInt("request_id"));
      out.write("\" class=\"btn btn-sm btn-success\">\n");
      out.write("                                         <span class=\"fa fa-pencil\"></span> Update\n");
      out.write("                                     </a>\n");
      out.write("                                 </td>\n");
      out.write("                                 \n");
      out.write("                                  <td>\n");
      out.write("                                     <a href=\"delete_request.jsp?id=");
      out.print(rs.getInt("request_id"));
      out.write("\" class=\"btn btn-sm btn-danger\">\n");
      out.write("                                         <span class=\"fa fa-pencil\"></span> Delete\n");
      out.write("                                     </a>\n");
      out.write("                                 </td>\n");
      out.write("                             </tr>\n");
      out.write("                             \n");
      out.write("                             ");

                             
                             x++;
                         }
                    }
                    catch(Exception  e)
                    {
                        out.println(e);
                    }
                
      out.write("\n");
      out.write("               \n");
      out.write("                \n");
      out.write("            </table>\n");
      out.write("            \n");
      out.write("            \n");
      out.write("        </div>\n");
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
