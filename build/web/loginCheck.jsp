<%@ page import="java.sql.*"%>

<%
String uname_jsp = request.getParameter("uname");
String pass_jsp  = request.getParameter("pass");


 session.setAttribute("session_name",uname_jsp);

try {
    Class.forName("com.mysql.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/skyline_crm_db",
        "root",
        ""
    );

    // Admin Login Check First
    if("admin".equals(uname_jsp) && "admin@123".equals(pass_jsp)) {
        response.sendRedirect("admin_dashboard.jsp");
    } 
    else {

        String sql = "SELECT * FROM newuser WHERE uname=? AND pass=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, uname_jsp);
        ps.setString(2, pass_jsp);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            response.sendRedirect("emp_dashboard.jsp");
        } else {
            response.sendRedirect("Invalid.jsp");
        }

        rs.close();
        ps.close();
    }

    conn.close();

} catch(Exception e) {
    out.print(e);
}
%>