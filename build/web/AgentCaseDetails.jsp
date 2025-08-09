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
            String userid = (String) session.getAttribute("Agent");

            String msg = (String) session.getAttribute("MSG");
%>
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
 			          <%@include file="agent.html" %>
      </div>
    </div>
    <div id="site_content">
      <div class="sidebar">
        <!-- insert your sidebar items here -->



      </div>
      <div id="content" style="width: 850px; height: 550px; overflow: auto;">
        <!-- insert the page content here -->
        <h1>View Case Details</h1>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <form>
                                    <table width="100%">
                                    <tr class="heading">
                                          <td width="8%">
                                            &nbsp;&nbsp;Case&nbsp;Id&nbsp;&nbsp;
                                        </td>
                                        <td width="8%">
                                            &nbsp;&nbsp;Download&nbsp;&nbsp;&nbsp;
                                        </td>
                                        <td width="10%">
                                            &nbsp;&nbsp;Case&nbsp;Name&nbsp;&nbsp;
                                        </td>
                                        <td width="12%">
                                           &nbsp;&nbsp;Complition&nbsp;Date&nbsp;&nbsp;
                                        </td>

                                    </tr>
                                    <%
                                                Connection con = null;
                                                PreparedStatement pst = null;
                                                ResultSet rst = null;
                                                try {
                                                    con = connection.Connect.makeCon();
                                                    String query = "select * from createcase where agent ='" + userid + "'";

                                                    pst = con.prepareStatement(query);
                                                    rst = pst.executeQuery();
                                                    while (rst.next()) {

                                    %>
                                    <tr class="text">
                                                                                       <td><%= rst.getString(1)%></td>
                                                               <td  align="center"><a href="UploadedImage/<%= rst.getString(2)%>">Downloads</a></td>
                                        <td><%= rst.getString(4)%></td>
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
