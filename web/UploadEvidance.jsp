<!DOCTYPE HTML>
<html>

<head>
  <title>Cybernetics_Protector</title>
  <meta name="description" content="website description" />
  <meta name="keywords" content="website keywords, website keywords" />
  <meta http-equiv="content-type" content="text/html; charset=windows-1252" />
  <link rel="stylesheet" type="text/css" href="style/style.css" title="style" />
</head>
<%
            String name = (String) session.getAttribute("Citizen");


%>
       <%@page import="java.sql.*" %>
    <%
         String userid = (String) session.getAttribute("Citizen");
                String userid1 = connection.Auto_Gen_ID.globalGenId("Evi-", "evi");
    %>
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
 			          <%@include file="citizen.html" %>
      </div>
    </div>
    <div id="site_content">
      <div class="sidebar">
        <!-- insert your sidebar items here -->



      </div>
      <div id="content">
        <!-- insert the page content here -->
        <h1>Welcome to the Upload Evidance Page </h1>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <form  action="evidance" method="post" enctype="multipart/form-data">
                                        <table  border="0" cellspacing="10" cellpadding="8"  align="center">
                                               <%             String msg = (String) session.getAttribute("MSG");
                                        if (msg != null) {
                            %>
                            <tr>
                                <td style="font-family: verdana;color: red;font-size: 10px" align="center" colspan="2"><%=msg%></td>
                            </tr>
                            <%
                                            session.removeAttribute("MES");
                                        } else {
                                            session.setAttribute("MES", "");
                                        }
                            %>
                                            <tr>
                                                <td>
                                                    <fieldset>
                                                        <legend class="tabHeading">Evidance Information</legend>
                                                        <table cellpadding="5" cellspacing="5">
                                                            <tr>
                                                                <td class="text"><span style="color: red;"></span>&nbsp;Evidance&nbsp;Id:</td>
                                                                <td> <input type= "text" size="25"  id="txthidden" name="txthidden" value="<%=userid1%>"></td>
                                                                <td class="text"><span style="color: gray;">*</span> &nbsp;Citizen&nbsp;Name:</td>
                                                 <td> <input type= "text" size="25"  id="txtname" name="txtname" value="<%=userid%>"></td>

                                                            </tr>
                                                            <tr>
                                                                                                <td class="text"><span style="color: red;">*</span>Evidance&nbsp;Name:</td>
                                                                <td> <input type= "text" size="25"  id="pwd" name="pwd"></td>

                                                                <td class="text">
                                                                    Upload &nbsp;Evidance&nbsp;Materials
                                                                </td>
                                                                <td>
                                                                    <input type="file" name="txtImage" id="txtImage"/>
                                                                </td>
       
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
