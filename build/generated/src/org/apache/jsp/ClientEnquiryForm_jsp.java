package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class ClientEnquiryForm_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("    <head> \n");
      out.write("        \n");
      out.write("  <link rel=\"stylesheet\" href=\"https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css\">\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js\"></script>\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js\"></script>\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js\"></script>\n");
      out.write("   \n");
      out.write("    \n");
      out.write("    <style>\n");
      out.write("        .formclass{\n");
      out.write("            width: 40%;\n");
      out.write("            padding: 20px;\n");
      out.write("            background: linear-gradient(to bottom right,purple,deeppink);\n");
      out.write("            color: white;\n");
      out.write("            margin-top: 50px;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("    </head>\n");
      out.write("    \n");
      out.write("    <link rel=\"stylesheet\"  href=\"header.css\">\n");
      out.write("    \n");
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
      out.write("        \n");
      out.write("        <div class=\"container\">\n");
      out.write("            <form name=\"f1\" action=\"addnewClientEnquiry.jsp\" class=\"formclass\" method=\"post\">\n");
      out.write("                <h5 class=\"mb-3 text-center text-warning\">New Employee Registraion Form </h5>\n");
      out.write("                \n");
      out.write("                <div class=\"row form-group\">\n");
      out.write("                    <div class=\"col-sm-6\">\n");
      out.write("                         <label>First Name</label>\n");
      out.write("                         <input type=\"text\" name=\"fname\" class=\"form-control\"> \n");
      out.write("                    </div>\n");
      out.write("                    \n");
      out.write("                    <div class=\"col-sm-6\">\n");
      out.write("                        <label>Last Name</label>\n");
      out.write("                        <input type=\"text\" name=\"lname\" class=\"form-control\"> \n");
      out.write("                    </div>\n");
      out.write("                </div>   <!--end of 1st row--->\n");
      out.write("                \n");
      out.write("                  <div class=\"row form-group\">\n");
      out.write("                    <div class=\"col-sm-6\">\n");
      out.write("                         <label>Phone No</label>\n");
      out.write("                         <input type=\"text\" name=\"phoneno\" class=\"form-control\"> \n");
      out.write("                    </div>\n");
      out.write("                    \n");
      out.write("                    <div class=\"col-sm-6\">\n");
      out.write("                        <label>Email ID</label>\n");
      out.write("                        <input type=\"text\" name=\"email\" class=\"form-control\"> \n");
      out.write("                    </div>\n");
      out.write("                </div>   <!--end of 2nd row--->\n");
      out.write("                \n");
      out.write("                   \n");
      out.write("                \n");
      out.write("               <div class=\"form-group\">\n");
      out.write("                    <label>Property Type</label>\n");
      out.write("                    <select name=\"property_type\" class=\"form-control\">\n");
      out.write("                        <option value=\"1-BHK\">1-BHK</option>\n");
      out.write("                        <option value=\"2-BHk \">2-BHK</option>\n");
      out.write("                          <option value=\"3-BHK\">3-BHK</option>\n");
      out.write("                          <option value=\"Bunglow\">Bunglow</option>\n");
      out.write("                    </select>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                \n");
      out.write("                 <div class=\"row form-group\">\n");
      out.write("                    <div class=\"col-sm-6\">\n");
      out.write("                         <label>Client Budget</label>\n");
      out.write("                         <input type=\"text\" name=\"client_budget\" class=\"form-control\"> \n");
      out.write("                    </div>\n");
      out.write("                    \n");
      out.write("                    <div class=\"col-sm-6\">\n");
      out.write("                        <label>Suggested Cost</label>\n");
      out.write("                        <input type=\"text\" name=\"suggested_cost\" class=\"form-control\"> \n");
      out.write("                    </div>\n");
      out.write("                </div>   <!--end of 2nd row--->\n");
      out.write("                \n");
      out.write("                \n");
      out.write("                <div class=\"form-group\">\n");
      out.write("                    <label>Status</label>\n");
      out.write("                    <input type=\"radio\" name=\"status\" value=\"Follow Up\" > Follow Up\n");
      out.write("                    <input type=\"radio\"name=\"status\"  value=\"Lead\"> Lead\n");
      out.write("                    <input type=\"radio\"name=\"status\" value=\"Not Interested\"> Not Interested\n");
      out.write("                    \n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                  <div class=\"form-group\">\n");
      out.write("                    <label>Handled By</label>\n");
      out.write("                    <input type=\"text\" name=\"handled_by\" class=\"form-control\"> \n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                <div class=\"form-group\">\n");
      out.write("                    <button class=\"btn btn-warning btn-sm\" type=\"submit\">Submit</button>\n");
      out.write("                    <button class=\"btn btn-warning btn-sm\">Reset</button>\n");
      out.write("                </div>\n");
      out.write("               \n");
      out.write("            </form>\n");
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
