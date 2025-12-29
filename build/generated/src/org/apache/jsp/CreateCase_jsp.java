package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class CreateCase_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.Vector _jspx_dependants;

  static {
    _jspx_dependants = new java.util.Vector(1);
    _jspx_dependants.add("/citizen.html");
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

            String name = (String) session.getAttribute("Citizen");



      out.write("\n");
      out.write("       \n");
      out.write("    ");


                String userid = connection.Auto_Gen_ID.globalGenId("Case-", "case");
    
      out.write("\n");
      out.write("<body>\n");
      out.write("       <script src=\"scw.js\" type=\"text/javascript\"></script>\n");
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
      out.write("       <ul id=\"menu\">\n");
      out.write("          <!-- put class=\"selected\" in the li tag for the selected page - to highlight which page you're on -->\n");
      out.write("          <li class=\"selected\"><a href=\"CitizenAccount.jsp\">MyAccount</a></li>\n");
      out.write("        <li><a href=\"CitizenChat.jsp\">Online Chatting</a></li>\n");
      out.write("              <li><a href=\"OnlineJob.jsp\">Online Job</a></li>\n");
      out.write("                    <li><a href=\"Faq.jsp\">Faq</a></li>\n");
      out.write("                  <li><a href=\"Login.jsp\">Login&nbsp;Here</a></li>\n");
      out.write("        </ul>");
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
      out.write("      <div id=\"content\">\n");
      out.write("        <!-- insert the page content here -->\n");
      out.write("        <h1>Welcome to the Job Application Page </h1>\n");
      out.write("            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\n");
      out.write("                <form  action=\"createCase\" method=\"post\" enctype=\"multipart/form-data\">\n");
      out.write("                                        <table  border=\"0\" cellspacing=\"10\" cellpadding=\"8\"  align=\"center\">\n");
      out.write("                                               ");
             String msg = (String) session.getAttribute("MSG");
                                        if (msg != null) {
                            
      out.write("\n");
      out.write("                            <tr>\n");
      out.write("                                <td style=\"font-family: verdana;color: red;font-size: 10px\" align=\"center\" colspan=\"2\">");
      out.print(msg);
      out.write("</td>\n");
      out.write("                            </tr>\n");
      out.write("                            ");

                                            session.removeAttribute("Mess");
                                        } else {
                                            session.setAttribute("Mess", "");
                                        }
                            
      out.write("\n");
      out.write("                                            <tr>\n");
      out.write("                                                <td>\n");
      out.write("                                                    <fieldset>\n");
      out.write("                                                        <legend class=\"tabHeading\">Case Information</legend>\n");
      out.write("                                                        <table cellpadding=\"5\" cellspacing=\"5\">\n");
      out.write("                                                            <tr>\n");
      out.write("                                                                <td class=\"text\"><span style=\"color: red;\"></span>&nbsp;Case&nbsp;Id:</td>\n");
      out.write("                                                                <td> <input type= \"text\" size=\"25\"  id=\"txthidden\" name=\"txthidden\" value=\"");
      out.print(userid);
      out.write("\"></td>\n");
      out.write("                                                                <td class=\"text\"><span style=\"color: gray;\">*</span> &nbsp;Agent&nbsp;Name:</td>\n");
      out.write("                                                                <td class=\"text-1\"> <select name=\"cmbempid\" id=\"cmbempid\" style=\"width:37Px;\">\n");
      out.write("                                                    <option value=\"na\" selected> - - - - - Select - - - - </option>\n");
      out.write("                                                    ");

                                                                PreparedStatement pst2 = null;
                                                                Connection con2 = null;
                                                                ResultSet rst2 = null;
                                                                try {
                                                                    con2 = connection.Connect.makeCon();
                                                                    String query = "select uname from agent";
                                                                    pst2 = con2.prepareStatement(query);
                                                                    rst2 = pst2.executeQuery();
                                                                    while (rst2.next()) {

                                                    
      out.write("\n");
      out.write("                                                    <option value=\"");
      out.print(rst2.getString(1));
      out.write('"');
      out.write('>');
      out.print(rst2.getString(1));
      out.write("</option>\n");
      out.write("\n");
      out.write("                                                    ");

                                                                    }
                                                                } catch (Exception e) {
                                                                    e.printStackTrace();
                                                                }
                                                    
      out.write("\n");
      out.write("                                                </select></td>\n");
      out.write("\n");
      out.write("                                                            </tr>\n");
      out.write("                                                            <tr>\n");
      out.write("                                                                                                <td class=\"text\"><span style=\"color: red;\">*</span>Case&nbsp;Name:</td>\n");
      out.write("                                                                <td> <input type= \"text\" size=\"25\"  id=\"pwd\" name=\"pwd\"></td>\n");
      out.write("\n");
      out.write("                                                                <td class=\"text\">\n");
      out.write("                                                                    Upload &nbsp;Case&nbsp;Materials\n");
      out.write("                                                                </td>\n");
      out.write("                                                                <td>\n");
      out.write("                                                                    <input type=\"file\" name=\"txtImage\" id=\"txtImage\"/>\n");
      out.write("                                                                </td>\n");
      out.write("                                                            <tr>\n");
      out.write("                                                                <td class=\"text\"><span style=\"color: red;\">*</span>Completion&nbsp;Date&nbsp;:</td>\n");
      out.write("                                                                <td> <input type= \"text\" size=\"25\"  id=\"cpwd\" name=\"cpwd\" readonly onclick=\"scwShow(this,event)\"></td>\n");
      out.write("\n");
      out.write("                                                            </tr>\n");
      out.write("                                                        </table>\n");
      out.write("                                                    </fieldset>\n");
      out.write("                                                </td>\n");
      out.write("                                            </tr>\n");
      out.write("\n");
      out.write("\n");
      out.write("                                            <tr>\n");
      out.write("                                                <td align=\"center\" colspan=\"2\" >\n");
      out.write("                                                    <input type=\"submit\" onclick= \"return valid2()\"value=\"Submit\" onclick=\"return validate1();\"/>\n");
      out.write("                                                    <input type= \"reset\" value=\"Reset\">\n");
      out.write("                                                </td>\n");
      out.write("                                            </tr>\n");
      out.write("                                        </table>\n");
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
