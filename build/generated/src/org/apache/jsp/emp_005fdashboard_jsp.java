package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class emp_005fdashboard_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("        \n");
      out.write("  <link rel=\"stylesheet\" href=\"https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css\">\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js\"></script>\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js\"></script>\n");
      out.write("  <script src=\"https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js\"></script>\n");
      out.write("  \n");
      out.write("  <link rel=\"stylesheet\"  href=\"header.css\">\n");
      out.write("  \n");
      out.write("  <style>\n");
      out.write("      body{\n");
      out.write("          background-image: url(\"pics/skyscraper.jpg\");\n");
      out.write("          background-repeat: no-repeat;\n");
      out.write("          background-size: cover;  \n");
      out.write("      }\n");
      out.write("      .cardbox{\n");
      out.write("          background: rgba(0,0,0,0.4);\n");
      out.write("          \n");
      out.write("      }\n");
      out.write("      ul{\n");
      out.write("           background: rgba(0,0,0,0.4);\n");
      out.write("           padding: 10px;\n");
      out.write("      }\n");
      out.write("     \n");
      out.write("      \n");
      out.write("  </style>\n");
      out.write("    </head>\n");
      out.write("    <body>\n");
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
      out.write("          \n");
      out.write("             <h4 class=\"text-center mt-5\">Employee Dashboard</h4>\n");
      out.write("            <div class=\"row mt-5 text-center\">\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"ClientEnquiryForm.jsp\">  \n");
      out.write("                    <div class=\"card cardbox p-3\">\n");
      out.write("                        CLIENT ENQUIRY \n");
      out.write("                    </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                 <div class=\"col-md-3\">\n");
      out.write("                     <a href=\"display_all_enquires.jsp\">\n");
      out.write("                    <div class=\"card cardbox p-3\">\n");
      out.write("                        ALL ENQUIRY FORMS\n");
      out.write("                    </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                 <div class=\"col-md-3\">\n");
      out.write("                     <a href=\"DisplayFollowUp.jsp\">\n");
      out.write("                    <div class=\"card cardbox p-3\">\n");
      out.write("                         FOLLOW UP DETAILS\n");
      out.write("                    </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("              <div class=\"col-md-3\">\n");
      out.write("                   <a href=\"DisplayLead.jsp\">\n");
      out.write("                        <div class=\"card cardbox p-3\">\n");
      out.write("                             CLIENT LEAD DETAILS \n");
      out.write("                        </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("            </div>    <!--end of 1St row--------->\n");
      out.write("            \n");
      out.write("             <div class=\"row mt-5 text-center\">\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"NewFlatBookingForm.jsp\"> \n");
      out.write("                    <div class=\"card p-3 cardbox \">\n");
      out.write("                        NEW BOOKING\n");
      out.write("                    </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"display_flat_booking.jsp\">  \n");
      out.write("                    <div class=\"card p-3 cardbox\">\n");
      out.write("                        BOOKED FLATS \n");
      out.write("                    </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"FlatSaleEntryForm.jsp\">\n");
      out.write("                     <div class=\"card p-3 cardbox\"> \n");
      out.write("                         FLAT SALE ENTRY\n");
      out.write("                     </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"displaySoldOutFlat.jsp\">\n");
      out.write("                     <div class=\"card p-3 cardbox\"> \n");
      out.write("                            SOLD OUT FLATS \n");
      out.write("                        </div>\n");
      out.write("                    </a>\n");
      out.write("                    </div>      \n");
      out.write("            </div>    <!--end of 2nd row--------->\n");
      out.write("            \n");
      out.write("            \n");
      out.write("            \n");
      out.write("             <div class=\"row mt-5 text-center\">\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"PettyCashEntryForm.jsp\">\n");
      out.write("                    <div class=\"card p-3 cardbox \"> \n");
      out.write("                        PETTY CASH ENTRY\n");
      out.write("                    </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"displayPettyCashEntry.jsp\">\n");
      out.write("                    <div class=\"card p-3 cardbox\"> \n");
      out.write("                        DISPLAY PETTY CASH\n");
      out.write("                    </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"EmployeePaymentEntryForm.jsp\">\n");
      out.write("                     <div class=\"card p-3 cardbox\"> \n");
      out.write("                         EMP PAYMENT FORM \n");
      out.write("                     </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"display_emp_payment_entry.jsp\">\n");
      out.write("                     <div class=\"card p-3 cardbox\">\n");
      out.write("                         DISPLAY EMP PAY\n");
      out.write("                     </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("            </div>    <!--end of 3rd row--------->\n");
      out.write("            \n");
      out.write("            <div class=\"row mt-5 text-center\">\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"RaiseRequestForm.jsp\">\n");
      out.write("                    <div class=\"card p-3 cardbox \"> \n");
      out.write("                        REQUEST RAISE \n");
      out.write("                    </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"display_request_raise.jsp\">\n");
      out.write("                    <div class=\"card p-3 cardbox\">\n");
      out.write("                        DISPLAY REQUEST\n");
      out.write("                    </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"VendorPaymentEntryForm.jsp\">\n");
      out.write("                     <div class=\"card p-3 cardbox\">\n");
      out.write("                         VENDOR PAYMENT \n");
      out.write("                     </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                    <a href=\"display_vendor_payment_entry.jsp\">\n");
      out.write("                     <div class=\"card p-3 cardbox\"> \n");
      out.write("                         DISPLAY VENDOR PAY\n");
      out.write("                     </div>\n");
      out.write("                    </a>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("            </div>    <!--end of 4th row--------->\n");
      out.write("            \n");
      out.write("            \n");
      out.write("        </div>       <!----end of container----->\n");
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
