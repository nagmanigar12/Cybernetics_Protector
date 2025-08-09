<%-- 
    Document   : AgUploadEvidence
    Created on : 22 Nov, 2011, 11:03:00 PM
    Author     : Kamal Kant
--%>
<!DOCTYPE HTML>
<html>

    <head>
        <title>Cybernetics_Protector</title>
        <meta name="description" content="website description" />
           <script src="scw.js" type="text/javascript"></script>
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
                    <%@include file="agent.html" %>
                </div>
            </div>
            <div id="site_content">
                <div class="sidebar">
                    <!-- insert your sidebar items here -->
                    <h3>Latest News</h3>
                    <h4>You Can Contact to Chief Agency</h4>
                    <h4> Agent Able to view case details.</h4>
                    <h4>Agent is able to encrypt & upload evidence or data to Data Base.</h4>
                    <h4>Agent is Able to view resources from ministry or chief.</h4>
                    <h4>Citizen has Ability to see Success Stories.</h4>
                    <h4>Citizen can Chat assistance from Intelligence Agency..</h4>
                    <h4>Citizen has Ability to apply for a job in Secret Intelligence Agency.</h4>
                    <h4>Citizen Can Ability to give tips & suggestion. </h4>
                    <h4>Citizen has Ability to see Success Stories.</h4>


                </div>
                <div id="content">
                    <form action="uploadEvidence" method="post" enctype="multipart/form-data">
                        <!-- insert the page content here -->
                        <h1>Upload Evidence (Encrypted Format)</h1>
                        <table>
                            <tr>
                                <td>
                                    Upload File
                                </td>
                                <td>
                                    <input type="file" name="FileUpload" id="fileUpload" size="30" >
                                </td>
                            <tr>
                                <td>
                                    Date
                                </td>
                                <td>
                                    <input type="text" name="txtDate" id="txtDate" size="30" readonly onclick="scwShow(this,event)" >
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Description
                                </td>
                                <td>
                                    <textarea style="height: 100px;width: 200px;" name="txtdescription" id="ttxtdescription"></textarea>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2" >
                                    <input type="submit" value="Submit"  style="margin-left: 120px;">
                                    <input type="reset" value="Reset">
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
