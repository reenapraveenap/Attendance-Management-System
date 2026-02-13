
<%@ Page Title="" Language="C#" MasterPageFile="~/Views/MasterPage.Master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="AMS.Views.Registration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <%---------------scripts-------------%>

    <link href="../Models/Styles/Registeration.css" rel="stylesheet" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="../Models/Scripts/Registeration.js"></script>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <%-----------------body---------------%>
    <section class="body">
        <div class="container">
            <div class="title">Registration Here</div>
            <div class="content">

                <form id="form">
                    <div class="user-details">
                        <div class="input-box">
                            <label class="details">Full Name</label>
                            <input type="text" id="Fullname" placeholder="Enter your name" onkeypress="return ValidateAlphabets(event)" />
                        </div>
                        <div class="input-box">
                            <label class="details">Username</label>
                            <input type="text" id="Username" placeholder="Enter your username" />
                        </div>
                        <div class="input-box">
                            <label class="details">Email</label>
                            <input type="text" id="email" placeholder="Enter your email" />
                        </div>
                        <div class="input-box">
                            <label class="details">Phone Number</label>
                            <input type="text" id="PhoneNumber" placeholder="Enter your number" maxlength="10" onkeypress="return validatefun(event)" />
                        </div>
                        <div class="input-box">
                            <label class="details">Date of birth</label>
                            <input type="date" id="dob" placeholder="Enter your date of brith" />
                        </div>
                        <div class="input-box">
                            <label class="details">Branch</label>
                            <select name="branch" id="branch">
                            </select>
                        </div>
                        <%--<div class="input-box">
                       <label class="details">Address</label>
                       <textarea id="textarea"  placeholder="Enter your address"  rows="4" cols="50"  required></textarea>
                      
                   </div>--%>
                        <div class="input-box">
                            <label class="details">City</label>
                            <input type="text" id="city" placeholder="Enter your City" onkeypress="return ValidateAlphabets(event)" />
                        </div>
                        <div class="input-box">
                            <label class="details">Pin code</label>
                            <input type="text" id="pinCode" placeholder="Enter your pin code" maxlength="6" onkeypress="return validatefun(event)" />
                        </div>
                        <div class="input-box">
                            <label class="details">Password</label>
                            <input type="password" id="Password" placeholder="Enter your password" />
                        </div>
                        <div class="input-box">
                            <label class="details">Confirm Password</label>
                            <input type="password" id="confrimPassword" placeholder="Confirm your password" />
                        </div>

                    </div>

                    <div class="gender-details">
                        <label class="gender-title" for="gender" style="padding-top: 20px;">Gender</label><br />
                        <br />
                        <input type="radio" name="gender" id="male" value="Male" />
                        <label class="gender-title" for="gender" style="margin-right: 20px;">Male</label>
                        <input type="radio" name="gender" id="female" value="Female" />
                        <label class="gender-title" for="gender">Female</label>
                        <input type="radio" name="gender" id="not_to_prefer" value="Not Prefer" />
                        <label class="gender-title" for="gender">Prefer not to say</label>
                    </div>

                    <br />
                    <div class="file">
                        <label for="fileinput">Select an Image:</label><br />
                        <input type="file" id="fileinput" accept="image/*" />
                    </div>

                    <div class="button">
                        <input type="button" onclick="return Validate()" value="Register" />
                    </div>

                </form>
            </div>
        </div>

    </section>

</asp:Content>
