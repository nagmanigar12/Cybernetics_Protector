<!DOCTYPE HTML>
<html>

<head>
  <title>Cybernetics_Protector</title>
  <meta name="description" content="website description" />
  <meta name="keywords" content="website keywords, website keywords" />
  <meta http-equiv="content-type" content="text/html; charset=windows-1252" />
  <link rel="stylesheet" type="text/css" href="style/style.css" title="style" />
</head> <%
            String userid = (String) session.getAttribute("Agent");
   String  id = request.getParameter("id");

%>
 <script type="text/javascript">
            function validatePassword(){
                if(document.getElementById("pwd").value!=document.getElementById("cpwd")){
                    alert("Please enter correct confirm password !");
                    return false;
                }
            }
        </script>

<body>
       <script src="scw.js" type="text/javascript"></script>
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
 			          <%@include file="agent.html" %>
      </div>
    </div>
    <div id="site_content">
      <div class="sidebar">
        <!-- insert your sidebar items here -->



      </div>
      <div id="content">
        <!-- insert the page content here -->
        <h1>Welcome to the New Agent Page </h1>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <form  action="reply" method="post">
                                        <table  border="0" cellspacing="10" cellpadding="8"  align="center">
                                               <%             String msg = (String) session.getAttribute("MSG");
                                        if (msg != null) {
                            %>
                            <tr>
                                <td style="font-family: verdana;color: red;font-size: 10px" align="center" colspan="2"><%=msg%></td>
                            </tr>
                            <%
                                            session.removeAttribute("Mess");
                                        } else {
                                            session.setAttribute("Mess", "");
                                        }
                            %>
                                            <tr>
                                                <td>
                                                    <fieldset>
                                                        <legend class="tabHeading">Faq</legend>
                                                        <table cellpadding="5" cellspacing="5">
                          <%
                                      
                                                    msg = (String) session.getAttribute("MSG");
                                                    if (msg != null) {
                                        %>
                                        <tr>
                                            <td style="font-family: verdana;color: #9999ff;font-size: 14px" align="center" colspan="2"><%=msg%></td>
                                        </tr>
                                        <%
                                                        session.removeAttribute("MSG");
                                                    } else {
                                                        session.setAttribute("MSG", "");
                                                    }
                                        %>
                                        <tr>
                                            <td class="login-text">
                                                 Id
                                            </td>
                                            <td>
                                                <input type= "text" size="20"  readonly id="txtid" name="txtid" value="<%=id%>">
                                            </td>

                                            <td class="login-text">
                                             Comment Here
                                            </td>
                                            <td>
                                                <input type="text" name="txtcname" id="txtcname" size="20" class="input-text">
                                            </td>
                                        </tr>
                                        <tr>

                                            <td>
                                                <input type="hidden" name="txtfee" id="txtfee" size="20" class="input-text" value="<%=userid%>">
                                            </td>

                                        </tr>
                                                        </table>
                                                    </fieldset>
                                                </td>
                                            </tr>


                                            <tr>
                                                <td align="center" colspan="2" >
                                                    <input type="submit" onclick= "return valid2()"value="Submit" onclick="return validate1();"/>
                                                    <input type= "reset" value="Reset">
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
