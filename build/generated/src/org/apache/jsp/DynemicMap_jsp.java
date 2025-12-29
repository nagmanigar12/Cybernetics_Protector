package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class DynemicMap_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.Vector _jspx_dependants;

  static {
    _jspx_dependants = new java.util.Vector(1);
    _jspx_dependants.add("/header.html");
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
      out.write("<body>\n");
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
      out.write("          <li class=\"selected\"><a href=\"index.jsp\">Home</a></li>\n");
      out.write("          <li><a href=\"AboutUs.jsp\">AboutUs</a></li>\n");
      out.write("          <li><a href=\"Services.jsp\">Servieces</a></li>\n");
      out.write("                  <li><a href=\"contact.jsp\">Contact Us</a></li>\n");
      out.write("                  <li><a href=\"Login.jsp\">Login&nbsp;Here</a></li>\n");
      out.write("        </ul>");
      out.write("\n");
      out.write("      </div>\n");
      out.write("    </div>\n");
      out.write("    <div id=\"site_content\">\n");
      out.write("      <div class=\"sidebar\">\n");
      out.write("        <!-- insert your sidebar items here -->\n");
      out.write("        <h3>Latest News</h3>\n");
      out.write("        <h4>You Can Contact to Chief Agency</h4>\n");
      out.write("        <h4> Agent Able to view case details.</h4>\n");
      out.write("        <h4>Agent is able to encrypt & upload evidence or data to Data Base.</h4>\n");
      out.write("        <h4>Agent is Able to view resources from ministry or chief.</h4>\n");
      out.write("            <h4>Citizen has Ability to see Success Stories.</h4>\n");
      out.write("            <h4>Citizen can Chat assistance from Intelligence Agency..</h4>\n");
      out.write("            <h4>Citizen has Ability to apply for a job in Secret Intelligence Agency.</h4>\n");
      out.write("            <h4>Citizen Can Ability to give tips & suggestion. </h4>\n");
      out.write("            <h4>Citizen has Ability to see Success Stories.</h4>\n");
      out.write("\n");
      out.write("\n");
      out.write("      </div>\n");
      out.write("      <div id=\"content\">\n");
      out.write("        <!-- insert the page content here -->\n");
      out.write("        <h1>Welcome to the Login Page</h1>\n");
      out.write("            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\n");
      out.write("      \t\t<h1>Find Us</h1>\n");
      out.write("\t\t\t\t\t\t<img src=\"images/img51.jpg\" alt=\"\" height=\"229\" width=\"255\" />\n");
      out.write("\t\t\t\t\t\t<a href=\"http://maps.google.com/maps?f=q&amp;source=s_q&amp;hl=en&amp;geocode=&amp;q=london&amp;sll=40.719388,-74.003005&amp;sspn=0.020426,0.045447&amp;ie=UTF8&amp;hq=&amp;hnear=Westminster,+London,+United+Kingdom&amp;ll=51.499981,-0.127373&amp;spn=0.025647,0.054932&amp;z=14&amp;iwloc=A&amp;output=embed?iframe=true\" class=\"wiew_map\">View Larger Map</a>\n");
      out.write("\n");
      out.write("\t\t\t\t\t\t<div style=\"height:15px\"></div>\n");
      out.write("\t\t\t\t\t\t<h1>Our Info</h1>\n");
      out.write("\t\t\t\t\t\t1234 SomeStreet<br/>\n");
      out.write("\t\t\t\t\t\tBrooklyn, NY 11201<br/>\n");
      out.write("\t\t\t\t\t\tPhone: 1(234) 567 8910<br/>\n");
      out.write("\t\t\t\t\t\tFax: 1(234) 567 8910<br/>\n");
      out.write("\t\t\t\t\t\tE-mail: companyname@yahoo.com\n");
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
