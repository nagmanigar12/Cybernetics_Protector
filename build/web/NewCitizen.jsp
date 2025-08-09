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

                String userid = connection.Auto_Gen_ID.globalGenId("Citizen-", "citizen");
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
                <form  action="citizen" method="post" enctype="multipart/form-data">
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
                                                        <legend class="tabHeading">Login Information</legend>
                                                        <table cellpadding="5" cellspacing="5">
                                                            <tr>
                                                                <td class="text"><span style="color: red;"></span>&nbsp;Agent&nbsp;Id:</td>
                                                                <td> <input type= "text" size="25"  id="txthidden" name="txthidden" value="<%=userid%>"></td>
                                                                <td class="text"><span style="color: gray;">*</span> User&nbsp;Name:</td>
                                                                <td class="text-1"><input type="text" size="25"  id="uname" name="uname"></td>

                                                            </tr>
                                                            <tr>
                                                                                                <td class="text"><span style="color: red;">*</span>Password&nbsp;:</td>
                                                                <td> <input type= "password" size="25"  id="pwd" name="pwd"></td>
                                                                <td class="text"><span style="color: red;">*</span>Confirm&nbsp;Password&nbsp;:</td>
                                                                <td> <input type= "password" size="25"  id="cpwd" name="cpwd"></td>

                                                            </tr>
                                                        </table>
                                                    </fieldset>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <fieldset>
                                                        <legend class="tabHeading">Personal Information</legend>
                                                        <table cellpadding="5" cellspacing="5">
                                                     
                                                               <tr>
                                                                <td class="text">
                                                                    Add&nbsp;&nbsp;Image
                                                                </td>
                                                                <td>
                                                                    <input type="file" name="txtImage" id="txtImage"/>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="text"><span style="color: red;">*</span>First&nbsp;Name:</td>
                                                                <td><input type="text" size="25"  id="txtname" name="txtname" onblur=" CheckForAlphabets(this)" ></td>
                                                                <td class="text"><span style="color: red;">*</span>Last&nbsp;Name&nbsp;:</td>
                                                                <td> <input type= text size="25"  id="txtlname" name="txtlname" onblur=" CheckForAlphabets(this)" ></td>
                                                            </tr>
                                                            <tr>
                                                                <td class="text"><span style="color: red;">*</span>
                                                                    Gender
                                                                </td>
                                                                <td class="text">
                                                                    <select  id="cmbgender"name="cmbgender" style="width: 180px">
                                                                        <option value="Select"> - - - - - - - - - Select- - - - - - - - - </option>
                                                                        <option value="Male">Male</option>
                                                                        <option value="Female">Female</option>
                                                                    </select>
                                                                </td>
                                                                <td class="text"><span style="color: red;">*</span>Date&nbsp;of&nbsp;Birth</td>
                                                                <td> <input type= text size="25" name="txtdb"  id="txtdb" readonly onclick="scwShow(this,event)" ></td>
                                                            </tr>
                                                            <tr>
                                                                <td class="text"><span style="color: red;">*</span>Contact&nbsp;Number:</td>
                                                                <td> <input type= text size="25"  id="number" name="number" onkeyup="contact(this)" onblur="mob()"></td>
                                                                <td class="text"><span style="color: red;">*</span>Email&nbsp;Id:</td>
                                                                <td><input type="text" size="25" id="txtemail" name="txtemail"  onblur="valid()"></td>
                                                            </tr>
                                                            <tr>
                                                                <td class="text">Address:</td>
                                                                <td><input type= text size="25"  id="txtaddress" name="txtaddress"></td>

                                                                <td class="text">City:</td>
                                                                <td>
                                                                    <select id="cmbcity"   name="cmbcity" style="width: 180px;">
                                                                        <option value="Select"> Select </option>
                                                                        <option value="Delhi">  Delhi </option>
                                                                        <option value="Gurgoan"> Gurgoan </option>
                                                                        <option value="Noida"> Noida </option>
                                                                    </select>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="text">Pin&nbsp;Code:</td>
                                                                <td> <input type= text size="25"  id="txtpin" name="txtpin" onkeyup="contact(this)" onblur="pin()"></td>
                                                                <td class="text">State:</td>
                                                                <td><input type= text size="25"  id="txtstate" name="txtstate"></td>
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
                                                                    </select>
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
