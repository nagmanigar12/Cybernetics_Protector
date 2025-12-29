package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class AgentJobList_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write(" <script type=\"text/javascript\">\n");
      out.write("            function validatePassword(){\n");
      out.write("                if(document.getElementById(\"pwd\").value!=document.getElementById(\"cpwd\")){\n");
      out.write("                    alert(\"Please enter correct confirm password !\");\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("            }\n");
      out.write("        </script>\n");
      out.write("           <script type=\"text/javascript\">\n");
      out.write("            function contact(i)\n");
      out.write("            {\n");
      out.write("                if(i.value.length>0)\n");
      out.write("                {\n");
      out.write("                    i.value = i.value.replace(/[^\\d]+/g, '');\n");
      out.write("\n");
      out.write("                }\n");
      out.write("            }\n");
      out.write("            function CheckForAlphabets(elem)\n");
      out.write("            {\n");
      out.write("                var alphaExp = /^[a-z A-Z]+$/;\n");
      out.write("                if(elem.value.match(alphaExp)){\n");
      out.write("                    return true;\n");
      out.write("                }else{\n");
      out.write("                    alert(\"give alphabatic name \");\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("            }\n");
      out.write("            function mob()\n");
      out.write("            {\n");
      out.write("                var rl=document.getElementById(\"number\").value;\n");
      out.write("                if(rl.toString().length<10)\n");
      out.write("                {\n");
      out.write("                    alert(\"Contact No. should be of ten digits\");\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("\n");
      out.write("            }\n");
      out.write("        </script>\n");
      out.write("        <script type=\"text/javascript\">\n");
      out.write("            function valid() {\n");
      out.write("                //alert('calling');\n");
      out.write("                var reg = /^([A-Za-z0-9_\\-\\.])+\\@([A-Za-z0-9_\\-\\.])+\\.([A-Za-z]{2,4})$/;\n");
      out.write("                // var address = document.forms[form_id].elements[txtemail_id].value;\n");
      out.write("                var address = document.getElementById('txtemail').value;\n");
      out.write("                if(reg.test(address) == false) {\n");
      out.write("                    alert('Invalid Email Address');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("            }\n");
      out.write("        </script>\n");
      out.write("          <script type=\"text/javascript\">\n");
      out.write("\n");
      out.write("                 function pin()\n");
      out.write("            {\n");
      out.write("                var rl=document.getElementById(\"txtpwd\").value;\n");
      out.write("                if(rl.toString().length<6)\n");
      out.write("                {\n");
      out.write("                    alert(\"Pin Number should be of Six digits\");\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("\n");
      out.write("            }\n");
      out.write("\n");
      out.write("        </script>\n");
      out.write("     <script type=\"text/javascript\">\n");
      out.write("            function validate()\n");
      out.write("            {\n");
      out.write("   var uname=document.getElementById('uname');\n");
      out.write("                if(uname.value.trim()==\"\")\n");
      out.write("                {\n");
      out.write("                  alert(\"User Name Field Cannot Be Blank Left!!\");\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("\n");
      out.write("\n");
      out.write("                if(document.getElementById('pwd').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('Password Field  Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                if(document.getElementById('cpwd').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('Confirm Password Field Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                if(document.getElementById('txtImage').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('Image  Field  Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                if(document.getElementById('txtname').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('First Name Field  Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                          if(document.getElementById('txtlname').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('Last Name Field Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                if(document.getElementById('cmbgender').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('Gender Field  Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                        if(document.getElementById('txtdb').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('DOB Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                if(document.getElementById('number').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('Contact No. Field  Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                if(document.getElementById('txtemail').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('Email Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                        if(document.getElementById('txtaddress').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('Address Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                        if(document.getElementById('cmbcity').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('City Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                           if(document.getElementById('txtpin').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('Pin Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                           if(document.getElementById('txtstate').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('State Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("                           if(document.getElementById('cmbcountry').value == \"\");\n");
      out.write("                {\n");
      out.write("                    alert('City Cannot Be Blank Left!!');\n");
      out.write("                    return false;\n");
      out.write("                }\n");
      out.write("            }\n");
      out.write("\n");
      out.write("\n");
      out.write("        </script>\n");
      out.write("  <script type=\"text/javascript\">\n");
      out.write("\n");
      out.write("    function validate1(){\n");
      out.write("     if(document.getElementById(\"uname\").value==\"\"){\n");
      out.write("        alert(\"Please enter passport No. name !\");\n");
      out.write("        return false;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    if(document.getElementById(\"pwd\").value==\"\"){\n");
      out.write("        alert(\"Please enter Date of Issue No. name  !\");\n");
      out.write("        return false;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("\n");
      out.write("    if(document.getElementById(\"cpwd\").value==\"\"){\n");
      out.write("        alert(\"Please enter Place Of Issue !\");\n");
      out.write("        return false;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("     if(document.getElementById(\"txtname\").value==\"\"){\n");
      out.write("        alert(\"Please enter Name!\");\n");
      out.write("        return false;\n");
      out.write("    }\n");
      out.write("    if(document.getElementById(\"txtid\").value==\"\"){\n");
      out.write("        alert(\"Please select valid up to !\");\n");
      out.write("        return false;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("}\n");
      out.write("\n");
      out.write("    </script>\n");
      out.write("    ");


                String userid = connection.Auto_Gen_ID.globalGenId("Agent-", "agent");
    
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
      out.write("    <li><a href=\"ChFileZiped.jsp\">Zip File</a></li>\n");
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
      out.write("        <h1>Citizen Job Application List </h1>\n");
      out.write("            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\n");
      out.write("                <form>\n");
      out.write("                                    <table width=\"100%\">\n");
      out.write("                                    <tr class=\"heading\">\n");
      out.write("                                        <td width=\"8%\">\n");
      out.write("                                            &nbsp;&nbsp;User&nbsp;ID&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"10%\">\n");
      out.write("                                            &nbsp;&nbsp;User&nbsp;Name&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"12%\">\n");
      out.write("                                           &nbsp;&nbsp;First&nbsp;Name&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"12%\">\n");
      out.write("                                            &nbsp;&nbsp;Last&nbsp;Name&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("\n");
      out.write("                                        <td width=\"10%\">\n");
      out.write("                                            &nbsp;&nbsp;Gender&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"10%\">\n");
      out.write("                                            &nbsp;&nbsp;DOB&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"10%\">\n");
      out.write("                                            &nbsp;&nbsp;Contact&nbsp;No&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"10%\">\n");
      out.write("                                            &nbsp;&nbsp;Email&nbsp;ID&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"10%\">\n");
      out.write("                                            &nbsp;&nbsp;City&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"10%\">\n");
      out.write("                                            &nbsp;&nbsp;Pin&nbsp;Code&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                        <td width=\"10%\">\n");
      out.write("                                            &nbsp;&nbsp;Country&nbsp;&nbsp;\n");
      out.write("                                        </td>\n");
      out.write("                                    </tr>\n");
      out.write("                                    ");

                                                Connection con = null;
                                                PreparedStatement pst = null;
                                                ResultSet rst = null;
                                                try {
                                                    con = connection.Connect.makeCon();
                                                    String query = "select userid,uname,firstname,lastname,gender,dob,contactno,emailid,city,pincode,country from onlinejob";

                                                    pst = con.prepareStatement(query);
                                                    rst = pst.executeQuery();
                                                    while (rst.next()) {

                                    
      out.write("\n");
      out.write("                                    <tr class=\"text\">\n");
      out.write("                                        <td><a href=\"UpdateAgent.jsp?id=");
      out.print( rst.getString(1));
      out.write('"');
      out.write('>');
      out.print( rst.getString(1));
      out.write("</a></td>\n");
      out.write("\n");
      out.write("                                        <td>");
      out.print( rst.getString(2));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(3));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(4));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(5));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(6));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(7));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(8));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(9));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(10));
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print( rst.getString(11));
      out.write("</td>\n");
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
