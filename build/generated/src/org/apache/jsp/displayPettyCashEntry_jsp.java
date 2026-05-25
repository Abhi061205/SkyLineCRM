package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class displayPettyCashEntry_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("   <style>\n");
      out.write("       th{\n");
      out.write("           white-space: nowrap;\n");
      out.write("       }\n");
      out.write("   </style>\n");
      out.write("   \n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("        \n");
      out.write("        <ul>\n");
      out.write("            <li><a href=\"#\"><span class=\"brandname\">SkyLine CRM</span></a></li>\n");
      out.write("            <li class=\"datashift\"><a href=\"Logout.jsp\"class=\"btn btn-info btn-sm\">Logout</a></li>\n");
      out.write("            ");

                String ses_name=(String)session.getAttribute("session_name");
                
                String final_name=ses_name.toUpperCase();
             
      out.write("\n");
      out.write("            <li class=\"datashift\"><a href=\"#\">Welcome ");
 out.print(final_name);
      out.write("</a></li>\n");
      out.write("        </ul>\n");
      out.write("          \n");
      out.write("        \n");
      out.write("        <div class=\"container-fluid mt-5\">\n");
      out.write("            <h4 class=\"text-center\">Display Petty Cash Entry</h4>\n");
      out.write("            <a href=\"PettyCashEntryForm.jsp\" class=\"btn btn-info btn-sm\">\n");
      out.write("                <span class=\"fa fa-plus\"></span> Petty Cash Entry \n");
      out.write("            </a>\n");
      out.write("            <a href=\"emp_dashboard.jsp\" class=\"btn btn-info btn-sm\">\n");
      out.write("                <span class=\"fa fa-angle-double-left\"></span>  Go To Dashboard \n");
      out.write("            </a>\n");
      out.write("\n");
      out.write("            <table class=\"table table-bordered table-striped mt-3\">\n");
      out.write("                <tr>\n");
      out.write("                    <th>SRNO</th>\n");
      out.write("                    <th>Petty Cash ID</th>\n");
      out.write("                    <th>Purchase Date</th>\n");
      out.write("                    <th>Product Name</th>\n");
      out.write("                    <th>Purchase Rate</th>\n");
      out.write("                    <th>Purchase quantity</th>\n");
      out.write("                    <th>Bill Amount</th>\n");
      out.write("                    <th>Gst Amount</th>\n");
      out.write("                    <th>Final Bill Amount</th>\n");
      out.write("                    <th colspan=\"2\" class=\"text-center\">Action</th>\n");
      out.write("                </tr>\n");
      out.write("                ");
  
                    try{
                         Class.forName("com.mysql.jdbc.Driver");
                         Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
                         Statement st=conn.createStatement();
                         
                         ResultSet rs=st.executeQuery("select * from petty_cash_entry order by petty_cash_id desc");
                         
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
      out.print(rs.getInt("petty_cash_id") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("purchase_date") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("pname") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("purchase_rate") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("purchase_quantity") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("bill_amt") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("gst_amt") );
      out.write("</td>\n");
      out.write("                                 <td>");
      out.print(rs.getString("final_bill_amt") );
      out.write("</td>\n");
      out.write("                                \n");
      out.write("                               <td> \n");
      out.write("                                <a class=\"btn btn-danger\" href=\"delete_petty_cash_entry.jsp?id=");
      out.print(rs.getInt("petty_cash_id"));
      out.write("\" class=\"btn btn-sm btn-danger\" onclick=\"return confirm('Are you sure to delete Data ?')\">\n");
      out.write("                                     <span class=\"fa fa-trash\"></span> Delete\n");
      out.write("                                </a>\n");
      out.write("                              </td>\n");
      out.write("                              \n");
      out.write("                               <td> \n");
      out.write("                                <a class=\"btn btn-success\" href=\"update_flat_sale_entry.jsp?id=");
      out.print(rs.getInt("petty_cash_id"));
      out.write("\" class=\"btn btn-sm btn-success\">\n");
      out.write("                                     <span class=\"fa fa-pencil\"></span> Update\n");
      out.write("                                </a>\n");
      out.write("                              </td>\n");
      out.write("                            </tr>\n");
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
