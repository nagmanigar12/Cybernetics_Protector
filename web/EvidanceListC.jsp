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
       <script src="scw.js" type="text/javascript"></script>
           <%@page import="java.sql.*" %>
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
      <div id="content" style="width: 850px; height: 550px; overflow: auto;">
        <!-- insert the page content here -->
        <h1>Citizen Evidance List </h1>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <form>
                                    <table width="100%">
                                    <tr class="heading">
                                          <td width="8%">
                                            &nbsp;&nbsp;Evidance&nbsp;ID&nbsp;&nbsp;
                                        </td>
                                        <td width="8%">
                                            &nbsp;&nbsp;Evidance&nbsp;Title&nbsp;&nbsp;
                                        </td>
                                                <td width="8%">
                                            &nbsp;&nbsp;Uploaded&nbsp;By&nbsp;&nbsp;
                                        </td>
                                        <td width="10%">
                                            &nbsp;&nbsp;&nbsp;Download&nbsp;&nbsp;
                                        </td>
                                        <td width="12%">
                                           &nbsp;&nbsp;Upload&nbsp;Date&nbsp;&nbsp;
                                        </td>

                                    </tr>
                                    <%
                                                Connection con = null;
                                                PreparedStatement pst = null;
                                                ResultSet rst = null;
                                                try {
                                                    con = connection.Connect.makeCon();
                                                    String query = "select * from evidance";

                                                    pst = con.prepareStatement(query);
                                                    rst = pst.executeQuery();
                                                    while (rst.next()) {

                                    %>
                                    <tr class="text">
                                                 <td><%= rst.getString(1)%></td>
                                        <td><%= rst.getString(4)%></td>
                                        <td><%= rst.getString(3)%></td>
                                           <td  align="center"><a href="UploadedImage/<%= rst.getString(2)%>">Downloads</a></td>
                                          <td><%= rst.getString(5)%></td>

                                    </tr>
                                    <%

                                                    }
                                                } catch (Exception e) {
                                                }


                                    %>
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
