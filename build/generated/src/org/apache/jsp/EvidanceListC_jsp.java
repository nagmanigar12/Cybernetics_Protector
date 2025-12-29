package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class EvidanceListC_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.Vector _jspx_dependants;

  static {
    _jspx_dependants = new java.util.Vector(1);
    _jspx_dependants.add("/chief.html");
  }

  private org.apache.jasper.runtime.ResourceInjector _jspx_resourceInjector;

  public Object getDependants() {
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
      _jspx_resourceInjector = (org.apache.jasper.runtime.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("<!DOCTYPE HTML>\n");
      out.write("<html>\n");
      out.write("\n");
      out.write("<head>\n");
      out.write("  <title>Cybernetics_Protector</title>\n");
      out.write("  <meta name=\"description\" content=\"website description\" />\n");
      out.write("  <meta name=\"keywords\" content=\"website keywords, website keywords\" />\n");
      out.write("  <meta http-equiv=\"content-type\" content=\"text/html; charset=windows-1252\" />\n");
      out.write("  <link rel=\"stylesheet\" type=\"text/css\" href=\"style/style.css\" title=\"style\" />\n");
      out.write("</head>\n");
      out.write("\n");
      out.write("\n");
      out.write("<body>\n");
      out.write("       <script src=\"scw.js\" type=\"text/javascript\"></script>\n");
      out.write("           \n");
      out.write("  <div id=\"main\">\n");
      out.write("    <div id=\"header\">\n");
      out.write("      <div id=\"logo\">\n");
      out.write("        <div id=\"logo_text\">\n");
      out.write("          <!-- class=\"logo_colour\", allows you to change the colour of the text -->\n");
      out.write("          <h1><a href=\"index.html\">Cybernetics<span class=\"logo_colour\">Protector</span></a></h1>\n");
      out.write("          <h2>Cybernetics Protector.</h2>\n");
      out.write("        </div>\n");
      out.write("      </div>\n");
      out.write("      <div id=\"menubar\">\n");
      out.write(" \t\t\t          ");
      out.write("<ul id=\"menu\">\n");
      out.write("    <!-- put class=\"selected\" in the li tag for the selected page - to highlight which page you're on -->\n");
      out.write("    <li><a href=\"ChiefAccount.jsp\">MyAccount</a></li>\n");
      out.write("    <li class=\"selected\"><a href=\"NewAgent.jsp\">New Agent</a></li>\n");
      out.write("    <li><a href=\"AgentList.jsp\">ViewAgent</a></li>\n");
      out.write("\n");
      out.write("    \n");
      out.write("    <li><a href=\"index.jsp\">Logout</a></li>\n");
      out.write("</ul>");
      out.write("\n");
      out.write("      </div>\n");
      out.write("    </div>\n");
      out.write("    <div id=\"site_content\">\n");
      out.write("      <div class=\"sidebar\">\n");
      out.write("        <!-- insert your sidebar items here -->\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("      </div>\n");
      out.write("      <div id=\"content\" style=\"width: 850px; height: 550px; overflow: auto;\">\n");
      out.write("        <!-- insert the page content here -->\n");
      out.write("        <h1>Citizen Evidance List </h1>\n");
      out.write("            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\n");
      out.write("                <form>\n");
      out.write("                                    <table width=\"100%\">\n");
      out.write("                                    <tr class=\"heading\">\n");
      out.write("                                          <td width=\"8%\">\n");
      out.write("                                            &nbsp;&nbsp;Evidance&nbsp;ID&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"8%\">\n");
      out.write("                                            &nbsp;&nbsp;Evidance&nbsp;Title&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                                <td width=\"8%\">\n");
      out.write("                                            &nbsp;&nbsp;Uploaded&nbsp;By&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"10%\">\n");
      out.write("                                            &nbsp;&nbsp;&nbsp;Download&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"12%\">\n");
      out.write("                                           &nbsp;&nbsp;Upload&nbsp;Date&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("\n");
      out.write("                                    </tr>\n");
      out.write("                                    ");

                                                Connection con = null;
                                                PreparedStatement pst = null;
                                                ResultSet rst = null;
                                                try {
                                                    con = connection.Connect.makeCon();
                                                    String query = "select * from evidance";

                                                    pst = con.prepareStatement(query);
                                                    rst = pst.executeQuery();
                                                    while (rst.next()) {

                                    
      out.write("\n");
      out.write("                                    <tr class=\"text\">\n");
      out.write("                                                 <td>");
      out.print( rst.getString(1));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(4));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(3));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(2));
      out.write("</td>\n");
      out.write("                                          <td>");
      out.print( rst.getString(5));
      out.write("</td>\n");
      out.write("\n");
      out.write("                                    </tr>\n");
      out.write("                                    ");


                                                    }
                                                } catch (Exception e) {
                                                }


                                    
      out.write("\n");
      out.write("                                </table>\n");
      out.write("                                    </form>\n");
      out.write("      </div>\n");
      out.write("    </div>\n");
      out.write("    <div id=\"content_footer\"></div>\n");
      out.write("    <div id=\"footer\">\n");
      out.write("      Copyright &copy;Cybernetics Protector\n");
      out.write("    </div>\n");
      out.write("  </div>\n");
      out.write("\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
