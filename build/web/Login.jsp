<!DOCTYPE HTML>
<html>

<head>
  <title>Cybernetics_Protector</title>
  <meta name="description" content="website description" />
  <meta name="keywords" content="website keywords, website keywords" />
  <meta http-equiv="content-type" content="text/html; charset=windows-1252" />
  <link rel="stylesheet" type="text/css" href="style/style.css" title="style" />
</head>

<body>
  <div id="main">
    <div id="header">
      <div id="logo">
        <div id="logo_text">
          <!-- class="logo_colour", allows you to change the colour of the text -->
          <h1><a href="index.html">Cybernetics<span class="logo_colour">Protector</span></a></h1>
          <h2>Cybernetics Protector.</h2>
        </div>
      </div>
      <div id="menubar">
 			          <%@include file="header.html" %>
      </div>
    </div>
    <div id="site_content">
      <div class="sidebar">
        <!-- insert your sidebar items here -->
        <h3>Latest News</h3>
            <marquee direction="up">
        <h4>You Can Contact to Chief Agency</h4>
        <h4> Agent Able to view case details.</h4>
        <h4>Agent is able to encrypt & upload evidence or data to Data Base.</h4>
        <h4>Agent is Able to view resources from ministry or chief.</h4>
            <h4>Citizen has Ability to see Success Stories.</h4>
            <h4>Citizen can Chat assistance from Intelligence Agency..</h4>
            <h4>Citizen has Ability to apply for a job in Secret Intelligence Agency.</h4>
            <h4>Citizen Can Ability to give tips & suggestion. </h4>
            <h4>Citizen has Ability to see Success Stories.</h4>

        </marquee>


      </div>
      <div id="content">
        <!-- insert the page content here -->
        <h1>Welcome to the Login Page</h1>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <form method="post" action="login">
                        <table width="100%" cellpadding="10" cellspacing="10">


                            <tr>
                                <td class="text">
                                    Login&nbsp;Type
                                </td>
                                <td align="right">
                                    <select name="cmbtype" id="cmbtype" class="login-text" style="width: 150px;">
                                        <option value="na"> -  - - - Select - - - - -</option>
                                        <option value="ministry">Ministry</option>
                                        <option value="chief">Chief</option>
                                          <option value="agent">Agent</option>
                                        <option value="citizen">Citizen</option>



                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td class="text" valign="top">
                                    &nbsp;User&nbsp;Name&nbsp;
                                </td>
                                <td valign="top" align="right">
                                    <input type="text" name="uname" id="uname" size="20px" class="input-text">
                                </td>
                            </tr>
                            <tr>
                                <td class="text">
                                    &nbsp;Password&nbsp;
                                </td>
                                <td align="right">
                                    <input type="password" name="txtpassword" id="txtpassword" size="20px" class="input-text">
                                </td>
                            </tr>
                            <%             String msg = (String) session.getAttribute("MSG");
                                        if (msg != null) {
                            %>
                            <tr>
                                <td style="font-family: verdana;color: red;font-size: 10px" align="center" colspan="2"><%=msg%></td>
                            </tr>
                            <%
                                            session.removeAttribute("MSG");
                                        } else {
                                            session.setAttribute("MSG", "");
                                        }
                            %>
                            <tr valign="top">
                                <td  style="height:34px" align="right" colspan="2">

                                    <input type="submit" name="btnsubmit" id="btnsubmit" value="Login">
                                       <input type="reset" name="btnreset" id="btnreset" value="Reset">
                                </td>
                            </tr>


                        </table>
                    </form>
      </div>
    </div>
    <div id="content_footer"></div>
    <div id="footer">
      Copyright &copy;Cybernetics Protector
    </div>
  </div>

</body>
</html>
