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

                String userid = connection.Auto_Gen_ID.globalGenId("Job-", "job");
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
        <h1>Welcome to the Job Application Page </h1>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <form  action="onlineJob" method="post" enctype="multipart/form-data">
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
                                                        <legend class="tabHeading">Job Information</legend>
                                                        <table cellpadding="5" cellspacing="5">
                                                            <tr>
                                                                <td class="text"><span style="color: red;"></span>&nbsp;Job&nbsp;Id:</td>
                                                                <td> <input type= "text" size="25"  id="txthidden" name="txthidden" value="<%=userid%>"></td>
                                                                <td class="text"><span style="color: gray;">*</span> User&nbsp;Name:</td>
                                                                <td class="text-1"><input type="text" size="25"  id="uname" name="uname"  value="<%=name%>"></td>

                                                            </tr>
                                                            <tr>
                                                                                                <td class="text"><span style="color: red;">*</span>Job &nbsp;Type:</td>
                                                                <td> <input type= "text" size="25"  id="pwd" name="pwd"></td>
                                                                <td class="text"><span style="color: red;">*</span>Job&nbsp;Name&nbsp;:</td>
                                                                <td> <input type= "text" size="25"  id="cpwd" name="cpwd"></td>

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
                                                                    Upload &nbsp;Resume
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
                                                                                                                 <td> <input type= text size="25"  id="cmbcity" name="cmbcity"></td>
                                                                
                                                            </tr>
                                                            <tr>
                                                                <td class="text">Pin&nbsp;Code:</td>
                                                                <td> <input type= text size="25"  id="txtpin" name="txtpin" onkeyup="contact(this)" onblur="pin()"></td>
                                                                <td class="text">State:</td>
                                                                <td>
                                                                <select name="state" id="txtstate">
					<option value="">Select State</option>
					<option value="Andaman and Nicobar Islands">Andaman and Nicobar Islands</option>
<option value="Andhra Pradesh">Andhra Pradesh</option>
<option value="Arunachal Pradesh">Arunachal Pradesh</option>
<option value="Assam">Assam</option>
<option value="Bihar">Bihar</option>
<option value="Chandigarh">Chandigarh</option>

<option value="Chhattisgarh">Chhattisgarh</option>
<option value="Dadar and Nagar Haveli">Dadar and Nagar Haveli</option>
<option value="Daman and Diu">Daman and Diu</option>
<option value="Delhi">Delhi</option>
<option value="Goa">Goa</option>
<option value="Gujarat">Gujarat</option>
<option value="Haryana">Haryana</option>
<option value="Himachal Pradesh">Himachal Pradesh</option>
<option value="Jammu and Kashmir">Jammu and Kashmir</option>

<option value="Jharkhand">Jharkhand</option>
<option value="Karnataka">Karnataka</option>
<option value="Kerala">Kerala</option>
<option value="Lakshadeep">Lakshadeep</option>
<option value="Madya Pradesh">Madya Pradesh</option>
<option value="Maharashtra">Maharashtra</option>
<option value="Manipur">Manipur</option>
<option value="Meghalaya">Meghalaya</option>
<option value="Mizoram">Mizoram</option>

<option value="Nagaland">Nagaland</option>
<option value="Orissa">Orissa</option>
<option value="Pondicherry">Pondicherry</option>
<option value="Punjab">Punjab</option>
<option value="Rajasthan">Rajasthan</option>
<option value="Sikkim">Sikkim</option>
<option value="Tamil Nadu">Tamil Nadu</option>
<option value="Tripura">Tripura</option>
<option value="Uttar Pradesh">Uttar Pradesh</option>

<option value="Uttaranchal">Uttaranchal</option>
<option value="West Bengal">West Bengal</option>
					</select></td>
                                                            </tr>
                                                            <tr>
                                                                <td class="text">Country:</td>
                                                              
                                                                 <td> <input type= text size="25"  id="cmbcountry" name="cmbcountry"></td>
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
