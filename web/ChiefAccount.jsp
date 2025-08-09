<!DOCTYPE HTML>
<html>

<head>
  <title>Cybernetics_Protector</title>
  <meta name="description" content="website description" />
  <meta name="keywords" content="website keywords, website keywords" />
  <meta http-equiv="content-type" content="text/html; charset=windows-1252" />
  <link rel="stylesheet" type="text/css" href="style/style.css" title="style" />
      <%@page import="java.sql.*" %>
</head>
<%
            String userid = (String) session.getAttribute("Chief");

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
        <h1>Welcome to the New Chief Page </h1>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                   <form  action="editMyAccount" method="post">
                            <table  border="0" cellspacing="20" cellpadding="8" style align="center" width="100%">
                                         <tr>
                <td class="text" colspan="1">
                    You are Welcome Mr.&nbsp;&nbsp;&nbsp;&nbsp;


                    <%=userid%>
                </td>

            </tr>

            <%
                        String imgpath = (String) session.getAttribute("IMG");
            %>
            <tr>
                <td>
                    <img src="UploadedImage/<%=imgpath%>" height="100x" width="100px;"/>
                </td>
            </tr>
                                <tr>
                                    <td>
                                        <fieldset>
                                            <legend class="text">Personal Information</legend>
                                            <table cellpadding="5" cellspacing="5" width="100%">
                                                <%
                                                            if (msg != null) {
                                                %>
                                                <tr>
                                                    <td style="font-family: verdana;color: red;font-size: 10px" align="center" colspan="4"><%=msg%></td>
                                                </tr>
                                                <%
                                                                session.removeAttribute("MSG1");
                                                            } else {
                                                                session.setAttribute("MSG1", "");
                                                            }
                                                %>
                                                <%
                                                            Connection con = null;
                                                            PreparedStatement pst = null;
                                                            ResultSet rst = null;
                                                            try {
                                                                con = connection.Connect.makeCon();
                                                                String query = "select * from chief where uname ='" + userid + "'";
                                                                pst = con.prepareStatement(query);
                                                                rst = pst.executeQuery();
                                                                while (rst.next()) {

                                                                    String user_id = rst.getString(1);

                                                                    String fname = rst.getString(4);
                                                                    String lname = rst.getString(5);
                                                                    String gender = rst.getString(6);
                                                                    String dob = rst.getString(7);
                                                                    String cno = rst.getString(8);
                                                                    String email = rst.getString(9);
                                                                    String add = rst.getString(10);
                                                                    String city = rst.getString(11);
                                                                    String pin = rst.getString(12);
                                                                    String state = rst.getString(13);
                                                                    String country = rst.getString(14);


                                                %>


                                                <tr>
                                                    <td class="text"><span style="color: red;">*</span>First Name:</td>
                                                    <td>
                                                        <input type="text" size="25"  id="txtname" name="txtname" onblur=" CheckForAlphabets(this)" value="<%=fname%>">
                                                        <input type="hidden" name="hiduid" id="hiduid" value="<%=user_id%>">
                                                    </td>
                                                    <td class="text"><span style="color: red;">*</span>Last Name :</td>
                                                    <td><input type= text size="25"  id="txtlname" name="txtlname" onblur=" CheckForAlphabets(this)" value="<%=lname%>" ></td>
                                                </tr>
                                                <tr>
                                                    <td class="text"><span style="color: red;">*</span>
                                                        Gender
                                                    </td>
                                                    <td>
                                                        <select  id="cmbgender"name="cmbgender" style="width: 180px" >
                                                            <option value="Select"> - - - - - - - - - Select- - - - - - - - - </option>
                                                            <option value="Male">Male</option>
                                                            <option value="Female">Female</option>
                                                            <option value="<%=gender%>" selected><%=gender%></option>
                                                        </select>
                                                    </td>
                                                    <td class="text"><span style="color: red;">*</span>Date of Birth</td>
                                                    <td><input type= text size="25" name="txtdb"  id="txtdb" readonly onclick="scwShow(this,event)" value="<%=dob%>"></td>
                                                </tr>
                                                <tr>
                                                    <td class="text"><span style="color: red;">*</span>Contact Number:</td>
                                                    <td><input type= text size="25"  id="number" name="number" onkeyup="CheckForIntegers(this)" onblur="mob(this)" value="<%=cno%>"></td>
                                                    <td class="text"><span style="color: red;">*</span>Email Id:</td>
                                                    <td><input type="text" size="25" id="txtemail" name="txtemail"  onblur=" mail()" value="<%=email%>"></td>
                                                </tr>
                                                <tr>
                                                    <td class="text">Address:</td>
                                                    <td><input type= text size="25"  id="txtaddress" name="txtaddress" value="<%=add%>" ></td>

                                                    <td class="text">City:</td>
                                                    <td>
                                                        <select id="cmbcity"   name="cmbcity" style="width: 180px;">
                                                            <option value="Select"> Select </option>
                                                            <option value="Delhi">  Delhi </option>
                                                            <option value="Gurgoan"> Gurgoan </option>
                                                            <option value="Noida"> Noida </option>
                                                            <option value="<%=city%>" selected><%=city%></option>
                                                        </select>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="text">Pin Code:</td>
                                                    <td> <input type= text size="25"  id="txtpin" name="txtpin" value="<%=pin%>"></td>
                                                    <td class="text">State:</td>
                                                    <td><input type= text size="25"  id="txtstate" name="txtstate" value="<%=state%>"></td>
                                                </tr>
                                                <tr>
                                                    <td class="text">Country:</td>
                                                    <td>
                                                        <select  id="cmbcountry"name="cmbcountry" style="width:180px">
                                                            <option value="Select">- - - - Select - - - - </option>
                                                            <option value="America">America</option>
                                                            <option value="Australia">Australia</option>
                                                            <option value="Africa">Africa</option>
                                                            <option value="Bangalore">Bangalore</option>
                                                            <option value="Bangkok">Bangkok</option>
                                                            <option value="India">India</option>
                                                            <option value="<%=country%>" selected><%=country%></option>
                                                        </select>
                                                    </td>
                                                </tr>
                                                <%

                                                                }
                                                            } catch (Exception e) {
                                                                e.printStackTrace();
                                                            }


                                                %>
                                                <tr><td>&nbsp;</td></tr>
                                              
                                            </table>
                                        </fieldset>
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
