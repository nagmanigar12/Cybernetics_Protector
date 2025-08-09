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
    <%

                String userid = connection.Auto_Gen_ID.globalGenId("Agent-", "agent");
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
        <h1>Welcome to the New Agent Page </h1>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <form>
                                    <table width="100%">
                                        <tr>
                                            <td>
                                                <a href="NewCitizen.jsp">New Citizen</a>
                                            </td>
                                        </tr>
                                    <tr class="heading">
                                        <td width="8%">
                                            &nbsp;&nbsp;Citizen&nbsp;ID&nbsp;&nbsp;
                                        </td>
                                        <td width="10%">
                                            &nbsp;&nbsp;Citizen&nbsp;Name&nbsp;&nbsp;
                                        </td>
                                        <td width="12%">
                                           &nbsp;&nbsp;First&nbsp;Name&nbsp;&nbsp;
                                        </td>
                                        <td width="12%">
                                            &nbsp;&nbsp;Last&nbsp;Name&nbsp;&nbsp;
                                        </td>

                                        <td width="10%">
                                            &nbsp;&nbsp;Gender&nbsp;&nbsp;
                                        </td>
                                        <td width="10%">
                                            &nbsp;&nbsp;DOB&nbsp;&nbsp;
                                        </td>
                                        <td width="10%">
                                            &nbsp;&nbsp;Contact&nbsp;No&nbsp;&nbsp;
                                        </td>
                                        <td width="10%">
                                            &nbsp;&nbsp;Email&nbsp;ID&nbsp;&nbsp;
                                        </td>
                                        <td width="10%">
                                            &nbsp;&nbsp;City&nbsp;&nbsp;
                                        </td>
                                        <td width="10%">
                                            &nbsp;&nbsp;Pin&nbsp;Code&nbsp;
                                        </td>
                                        <td width="10%">
                                            &nbsp;&nbsp;Country&nbsp;&nbsp;
                                        </td>
                                    </tr>
                                    <%
                                                Connection con = null;
                                                PreparedStatement pst = null;
                                                ResultSet rst = null;
                                                try {
                                                    con = connection.Connect.makeCon();
                                                    String query = "select userid,uname,firstname,lastname,gender,dob,contactno,emailid,city,pincode,country from citizen";

                                                    pst = con.prepareStatement(query);
                                                    rst = pst.executeQuery();
                                                    while (rst.next()) {

                                    %>
                                    <tr class="text">
                                        <td><a href="UpdateCitizen.jsp?id=<%= rst.getString(1)%>"><%= rst.getString(1)%></a></td>

                                        <td><%= rst.getString(2)%></td>
                                        <td><%= rst.getString(3)%></td>
                                        <td><%= rst.getString(4)%></td>
                                        <td><%= rst.getString(5)%></td>
                                        <td><%= rst.getString(6)%></td>
                                        <td><%= rst.getString(7)%></td>
                                        <td><%= rst.getString(8)%></td>
                                        <td><%= rst.getString(9)%></td>
                                        <td><%= rst.getString(10)%></td>
                                        <td><%= rst.getString(11)%></td>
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
