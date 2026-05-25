package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class DayBook_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("         \n");
      out.write("        \n");
      out.write("        \n");
      out.write("        \n");
      out.write("        ");

            int client_amt=0;
            int vendor_amt=0;
            int employee_amt=0;
            int petty_amt=0;
            int final_cost=0;
            
            try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_crm_db","root","");
        
        Statement st=conn.createStatement();
        
        ResultSet rs=st.executeQuery("select sum(purchased_cost) 'client_amt' from flat_sale_entry");
        
         if (rs.next())
         {
        client_amt = rs.getInt("client_amt");
          }
         
         ResultSet rsv=st.executeQuery("select sum(payment_amt) 'vendor_amt' from vendor_payment_entry");
        
         if (rsv.next())
         {
            vendor_amt = rsv.getInt("vendor_amt");
          }
         
         ResultSet rsemp=st.executeQuery("select sum(total_payment) 'employee_amt' from employee_payment_entry");
        
         if (rsemp.next())
         {
            employee_amt = rsemp.getInt("employee_amt");
          }
         
          ResultSet rspetty=st.executeQuery("select sum(final_bill_amt) 'petty_amt' from petty_cash_entry");
        
         if (rspetty.next())
         {
            petty_amt=rspetty.getInt("petty_amt");
          }
         
         //toal
         final_cost=client_amt-(vendor_amt+employee_amt+petty_amt);
         
                
         }
            catch(Exception e)
            {
                out.println(e);
            }
        
        
      out.write("\n");
      out.write("        \n");
      out.write("        \n");
      out.write("        <div class=\"container-fluid\">\n");
      out.write("           \n");
      out.write("                    \n");
      out.write("            <h2 class=\"text-center mt-3\">\n");
      out.write("                Day Book Account & Finance Details\n");
      out.write("            </h2>\n");
      out.write("\n");
      out.write("            \n");
      out.write("            \n");
      out.write("            <div class=\"row mt-5 text-center\">\n");
      out.write("                \n");
      out.write("                <div class=\"col-md-3\"> \n");
      out.write("                    <div class=\"card\">\n");
      out.write("                        <div class=\"card-header bg-info text-white\">\n");
      out.write("                            <h3> <span class=\"fa fa-angle-double-down\"></span> Client Payment</h3>\n");
      out.write("                        </div>\n");
      out.write("                        <div class=\"card-body\">\n");
      out.write("                            <img src=\"pics/clientpay.jpg\" width=\"100%\">\n");
      out.write("                        </div>\n");
      out.write("                        <div class=\"card-Footer\">\n");
      out.write("                            <h3> &#8377 ");
      out.print(client_amt);
      out.write(" /- </h3>\n");
      out.write("                        </div>\n");
      out.write("\n");
      out.write("                    </div>   <!--end of 1st card--->\n");
      out.write("                      \n");
      out.write("                </div>\n");
      out.write("                <div class=\"col-md-3\"> \n");
      out.write("                 <div class=\"card\">\n");
      out.write("                        <div class=\"card-header bg-info text-white\">\n");
      out.write("                            <h3> <span class=\"fa fa-angle-double-down\"></span> Vendor Payment</h3>\n");
      out.write("                        </div>\n");
      out.write("                        <div class=\"card-body\">\n");
      out.write("                            <img src=\"pics/vendorpayment.jpg\" width=\"100%\">\n");
      out.write("                        </div>\n");
      out.write("                        <div class=\"card-Footer\">\n");
      out.write("                            <h3> &#8377 ");
      out.print(vendor_amt);
      out.write(" /- </h3>\n");
      out.write("                        </div>\n");
      out.write("\n");
      out.write("                    </div>   <!--end of 2nd card--->\n");
      out.write("                </div>    \n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                     <div class=\"card\">\n");
      out.write("                        <div class=\"card-header bg-info text-white\">\n");
      out.write("                            <h3> <span class=\"fa fa-angle-double-down\"></span> Employee Payment</h3>\n");
      out.write("                        </div>\n");
      out.write("                        <div class=\"card-body\">\n");
      out.write("                            <img src=\"pics/clientpay.jpg\" width=\"100%\">\n");
      out.write("                        </div>\n");
      out.write("                        <div class=\"card-Footer\">\n");
      out.write("                            <h3> &#8377 ");
      out.print(employee_amt);
      out.write(" /- </h3>\n");
      out.write("                        </div>\n");
      out.write("\n");
      out.write("                    </div>   <!--end of 3rd card--->\n");
      out.write("              \n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                <div class=\"col-md-3\">\n");
      out.write("                     <div class=\"card\">\n");
      out.write("                        <div class=\"card-header bg-info text-white\">\n");
      out.write("                            <h3> <span class=\"fa fa-angle-double-down\"></span> Petty Cash Payment</h3>\n");
      out.write("                        </div>\n");
      out.write("                        <div class=\"card-body\">\n");
      out.write("                            <img src=\"pics/clientpay.jpg\" width=\"100%\">\n");
      out.write("                        </div>\n");
      out.write("                        <div class=\"card-Footer\">\n");
      out.write("                            <h3> &#8377 ");
      out.print(petty_amt);
      out.write(" /- </h3>\n");
      out.write("                        </div>\n");
      out.write("\n");
      out.write("                    </div>   <!--end of 4th card--->\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                \n");
      out.write("            </div>    <!---end of row--->\n");
      out.write("            \n");
      out.write("            <div class=\"row mt-3 text-center\">\n");
      out.write("                <div class=\"col-md-3\"></div>\n");
      out.write("                   \n");
      out.write("                <div class=\"col-md-6\">\n");
      out.write("                     <div class=\"card\">\n");
      out.write("                        <div class=\"card-header bg-info text-white\">\n");
      out.write("                            <h3> <span class=\"fa fa-angle-double-down\"></span> Final Amount</h3>\n");
      out.write("                        </div>\n");
      out.write("                         \n");
      out.write("                         \n");
      out.write("                        <div class=\"card-footer\">\n");
      out.write("                            <h3> &#8377 ");
      out.print(final_cost);
      out.write(" /- </h3>\n");
      out.write("                        </div>\n");
      out.write("\n");
      out.write("                    </div>\n");
      out.write("                </div>    \n");
      out.write("                <div class=\"col-md-2\"></div>\n");
      out.write("                \n");
      out.write("            </div>    <!---end of row--->\n");
      out.write("            \n");
      out.write("            \n");
      out.write("        </div>        <!---end of container--->\n");
      out.write("        \n");
      out.write("        \n");
      out.write("        \n");
      out.write("        \n");
      out.write("    </body>\n");
      out.write("    ");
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
