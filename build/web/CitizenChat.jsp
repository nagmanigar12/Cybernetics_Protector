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
            String userid = (String) session.getAttribute("Citizen");

            String msg = (String) session.getAttribute("MSG");
%>
 <script type="text/javascript">
            function validatePassword(){
                if(document.getElementById("pwd").value!=document.getElementById("cpwd")){
                    alert("Please enter correct confirm password !");
                    return false;
                }
            }
        </script>
           <script type="text/javascript">
            function contact(i)
            {
                if(i.value.length>0)
                {
                    i.value = i.value.replace(/[^\d]+/g, '');

                }
            }
            function CheckForAlphabets(elem)
            {
                var alphaExp = /^[a-z A-Z]+$/;
                if(elem.value.match(alphaExp)){
                    return true;
                }else{
                    alert("give alphabatic name ");
                    return false;
                }
            }
            function mob()
            {
                var rl=document.getElementById("number").value;
                if(rl.toString().length<10)
                {
                    alert("Contact No. should be of ten digits");
                    return false;
                }

            }
        </script>
        <script type="text/javascript">
            function valid() {
                //alert('calling');
                var reg = /^([A-Za-z0-9_\-\.])+\@([A-Za-z0-9_\-\.])+\.([A-Za-z]{2,4})$/;
                // var address = document.forms[form_id].elements[txtemail_id].value;
                var address = document.getElementById('txtemail').value;
                if(reg.test(address) == false) {
                    alert('Invalid Email Address');
                    return false;
                }
            }
        </script>
          <script type="text/javascript">

                 function pin()
            {
                var rl=document.getElementById("txtpwd").value;
                if(rl.toString().length<6)
                {
                    alert("Pin Number should be of Six digits");
                    return false;
                }

            }

        </script>
     <script type="text/javascript">
            function validate()
            {
   var uname=document.getElementById('uname');
                if(uname.value.trim()=="")
                {
                  alert("User Name Field Cannot Be Blank Left!!");
                    return false;
                }


                if(document.getElementById('pwd').value == "");
                {
                    alert('Password Field  Cannot Be Blank Left!!');
                    return false;
                }
                if(document.getElementById('cpwd').value == "");
                {
                    alert('Confirm Password Field Cannot Be Blank Left!!');
                    return false;
                }
                if(document.getElementById('txtImage').value == "");
                {
                    alert('Image  Field  Cannot Be Blank Left!!');
                    return false;
                }
                if(document.getElementById('txtname').value == "");
                {
                    alert('First Name Field  Cannot Be Blank Left!!');
                    return false;
                }
                          if(document.getElementById('txtlname').value == "");
                {
                    alert('Last Name Field Cannot Be Blank Left!!');
                    return false;
                }
                if(document.getElementById('cmbgender').value == "");
                {
                    alert('Gender Field  Cannot Be Blank Left!!');
                    return false;
                }
                        if(document.getElementById('txtdb').value == "");
                {
                    alert('DOB Cannot Be Blank Left!!');
                    return false;
                }
                if(document.getElementById('number').value == "");
                {
                    alert('Contact No. Field  Cannot Be Blank Left!!');
                    return false;
                }
                if(document.getElementById('txtemail').value == "");
                {
                    alert('Email Cannot Be Blank Left!!');
                    return false;
                }
                        if(document.getElementById('txtaddress').value == "");
                {
                    alert('Address Cannot Be Blank Left!!');
                    return false;
                }
                        if(document.getElementById('cmbcity').value == "");
                {
                    alert('City Cannot Be Blank Left!!');
                    return false;
                }
                           if(document.getElementById('txtpin').value == "");
                {
                    alert('Pin Cannot Be Blank Left!!');
                    return false;
                }
                           if(document.getElementById('txtstate').value == "");
                {
                    alert('State Cannot Be Blank Left!!');
                    return false;
                }
                           if(document.getElementById('cmbcountry').value == "");
                {
                    alert('City Cannot Be Blank Left!!');
                    return false;
                }
            }


        </script>
  <script type="text/javascript">

    function validate1(){
     if(document.getElementById("uname").value==""){
        alert("Please enter passport No. name !");
        return false;
    }

    if(document.getElementById("pwd").value==""){
        alert("Please enter Date of Issue No. name  !");
        return false;
    }


    if(document.getElementById("cpwd").value==""){
        alert("Please enter Place Of Issue !");
        return false;
    }

     if(document.getElementById("txtname").value==""){
        alert("Please enter Name!");
        return false;
    }
    if(document.getElementById("txtid").value==""){
        alert("Please select valid up to !");
        return false;
    }

}

    </script>
   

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
 			          <%@include file="citizen.html" %>
      </div>
    </div>
    <div id="site_content">
      <div class="sidebar">
        <!-- insert your sidebar items here -->



      </div>
      <div id="content" style="width: 850px; height: 550px; overflow: auto;">
        <!-- insert the page content here -->
        <h1>Welcome to the Citizen Chatting Page....  </h1>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <table align="center" cellspacing="5" cellpadding="5">
                      <tr>
                                        <td class="login-text" valign="top" colspan="2">
                                            <fieldset>
                                                <legend class="text-1">Member Chat</legend>
                                                     <form action="onlineChat" method="post">
                                    <table  align="center">


                                        <tr>
                                            <td class="text-1">
                                                User&nbsp;Name
                                            </td><td>


                                                <select name="cmbempid" id="cmbempid" style="width:37Px;">
                                                    <option value="na" selected> - - - - - Select - - - - </option>
                                                    <%
                                                                PreparedStatement pst2 = null;
                                                                Connection con2 = null;
                                                                ResultSet rst2 = null;
                                                                try {
                                                                    con2 = connection.Connect.makeCon();
                                                                    String query = "select uname from agent";
                                                                    pst2 = con2.prepareStatement(query);
                                                                    rst2 = pst2.executeQuery();
                                                                    while (rst2.next()) {

                                                    %>
                                                    <option value="<%=rst2.getString(1)%>"><%=rst2.getString(1)%></option>

                                                    <%
                                                                    }
                                                                } catch (Exception e) {
                                                                    e.printStackTrace();
                                                                }
                                                    %>
                                                </select>
                                            </td>
                                        </tr>
                                          <tr>
                                            <td height="15%" size="20"colspan="2">
                                                <div id="ReloadThis" style="border-style: outset;border: 1px solid gray;height: 130px;width: 180px;overflow: auto;">

                                                    <%     Statement st = null;
                                                                Connection conn = null;
                                                                ResultSet result = null;
                                                                conn =connection.Connect.makeCon();

                                                                try {
                                                                   String query = "select id,mess from chatting where sid='" + userid + "'";
                                                                    System.out.println("query is " + query);
                                                                    st = conn.createStatement();
                                                                    result = st.executeQuery(query);

                                                    %>

                                                    <%
                                                                                                                            while (result.next()) {

                                                                                                                                String name = result.getString(1);
                                                                                                                                String message = result.getString(2);


                                                    %>
                                                    <span style="font-size: 12px;color: green;font-weight: bold;"><%=name%></span>
                                                    &nbsp;:&nbsp;<span style="font-size: 12px;color: black;font-weight: bold;"><%=message%></span><br/>

                                                    <%
                                                                                                                            }
                                                    %>

                                                    <%
                                                                    st.close();
                                                                    conn.close();
                                                                } catch (Exception e) {
                                                                }

                                                    %>

                                                </div>
                                            </td>
                                        </tr>

                                        <tr>
                                            <td><input type="text" name="txtmessage" id="txtmessage" size="20"></td>
                                            <td>
                                                <input type="hidden" name="txtid" id="txtid" value="<%=userid%>">

                                            </td>
                                            <td>
                                                <input type="submit" name="btnsubmit" id="btnsubmit" value="Send"/>
                                            </td>
                                        </tr>


                                    </table>
                                </form>
                                                <br><br><br><br><br><br>
                                            </fieldset>
                                        </td>
                                    </tr>




                                </table>
      </div>
    </div>
    <div id="content_footer"></div>
    <div id="footer">
      Copyright &copy;Cybernetics Protector
    </div>
  </div>

</body>
</html>
