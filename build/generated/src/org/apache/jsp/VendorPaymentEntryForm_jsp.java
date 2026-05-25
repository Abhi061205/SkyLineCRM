package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class VendorPaymentEntryForm_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("            margin-top: 30px;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("    </head>\n");
      out.write("    \n");
      out.write("    <link rel=\"stylesheet\"  href=\"header.css\">\n");
      out.write("    \n");
      out.write("    <body>\n");
      out.write("        \n");
      out.write("        <ul>\n");
      out.write("            <li><a href=\"#\"><span class=\"brandname\">SKYLINE CRM</span></a></li>\n");
      out.write("            <li class=\"datashift\"><a href=\"#\"class=\"btn btn-info btn-sm\">Logout</a></li>\n");
      out.write("            <li class=\"datashift\"><a href=\"#\">Welcome Vaishanavi</a></li>\n");
      out.write("        </ul>\n");
      out.write("        \n");
      out.write("        <div class=\"container\">\n");
      out.write("            <form name=\"f1\" action=\"addNewVendorPaymentEntry.jsp\" class=\"formclass\" method=\"post\">\n");
      out.write("                <h5 class=\"mt-3 text-center text-warning\"> New Employee Payment Entry Form </h5>\n");
      out.write("                \n");
      out.write("                <div class=\"row form-group\">\n");
      out.write("                    <div class=\"col-sm-6\">\n");
      out.write("                         <label>Payment Date</label>\n");
      out.write("                         <input type=\"date\" name=\"payment_date\" class=\"form-control\"> \n");
      out.write("                    </div>\n");
      out.write("                    \n");
      out.write("                    <div class=\"col-sm-6\">\n");
      out.write("                        <label>Company Name</label>\n");
      out.write("                        <input type=\"text\" name=\"comp_name\" class=\"form-control\"> \n");
      out.write("                    </div>\n");
      out.write("                </div>   <!--end of 1st row--->\n");
      out.write("                \n");
      out.write("                  <div class=\"row form-group\">\n");
      out.write("                    <div class=\"col-sm-6\">\n");
      out.write("                        <label>Payment Amount</label>\n");
      out.write("                         <input type=\"text\" name=\"payment_amt\" class=\"form-control\"> \n");
      out.write("                    </div>\n");
      out.write("                    \n");
      out.write("                      <div class=\"col-sm-6\">\n");
      out.write("                    <label>Services</label>\n");
      out.write("                    <select name=\"services\" class=\"form-control\">\n");
      out.write("                          <option value=\"IT\">IT</option>\n");
      out.write("                          <option value=\"Comp\">Computer</option>\n");
      out.write("                          <option value=\"Marketing\">Marketing</option>\n");
      out.write("                          <option value=\"Salesmane\">Salesman</option>\n");
      out.write("                    </select>\n");
      out.write("                      </div>\n");
      out.write("                </div>   <!--end of 2nd row--->\n");
      out.write("                \n");
      out.write("                \n");
      out.write("                <div class=\"form-group\">\n");
      out.write("                    <label>Payment Modes</label> \n");
      out.write("                    <br>\n");
      out.write("                    <input type=\"radio\" name=\"payment_mode\" value=\"NetBanking Payment\" > Net Banking Payment                     \n");
      out.write("                    <input type=\"radio\" name=\"payment_mode\" value=\"Cheque\" > Cheque Payment <br>\n");
      out.write("                    <input type=\"radio\" name=\"payment_mode\" value=\"UPI\"> UPI Payment \n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                 <div class=\"form-group\">\n");
      out.write("                    <label>Payment Discription</label>\n");
      out.write("                    <input type=\"text\" name=\"payment_discription\" class=\"form-control\"> \n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                 <div class=\"form-group\">\n");
      out.write("                    <label>Payment By</label>\n");
      out.write("                    <input type=\"text\" name=\"payment_by\" class=\"form-control\"> \n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("               \n");
      out.write("                \n");
      out.write("                <div class=\"form-group\">\n");
      out.write("                    <button class=\"btn btn-warning btn-sm\" type=\"submit\">Submit</button>\n");
      out.write("                    <button class=\"btn btn-warning btn-sm\">Cancel</button>\n");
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
