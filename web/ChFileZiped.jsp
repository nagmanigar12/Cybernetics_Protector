<%-- 
    Document   : ChFileZiped
    Created on : 21 Nov, 2011, 12:06:22 AM
    Author     : Kamal Kant
--%>
<!DOCTYPE HTML>
<html>

    <head>
        <title>Cybernetics_Protector</title>
        <meta name="description" content="website description" />
        <meta name="keywords" content="website keywords, website keywords" />
        <meta http-equiv="content-type" content="text/html; charset=windows-1252" />
        <link rel="stylesheet" type="text/css" href="style/style.css" title="style" />
    </head>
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
                    <%@include file="chief.html" %>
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
                    <form  action="zipFile" method="post" enctype="multipart/form-data">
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
                                <td class="text"><span style="color: red;"></span>&nbsp;File Name:</td>
                                <td class="text-1"><input type="text" size="35"  id="txtfname" name="txtfname"></td>
                            </tr>
                            <tr>
                                <td class="text"><span style="color: red;"></span>&nbsp;Description:</td>
                                <td class="text-1">
                                    <textarea style="height: 100px;width: 200px;" name="txtdescription" id="txtdescription"></textarea>
                                </td>
                            </tr>



                            <tr>
                                <td class="text"><span style="color: red;"></span>&nbsp;Select File:</td>
                                <td class="text-1"><input type="file" size="35"  id="txtfile" name="txtfile"></td>
                            </tr>

                            <tr>
                                <td align="center" colspan="2" >
                                    <input type="submit" name="btnzip" value="Zip"/>                                    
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
