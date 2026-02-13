<%@ Page Title="" Language="C#" MasterPageFile="~/Views/MasterPage.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="AMS.Views.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <%--------scripts--------%>
    <script src="../Models/Scripts/CDN.js"></script>
    <link href="../Models/Styles/Login.css" rel="stylesheet" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="../Models/Scripts/Login.js"></script>


   <%-- -------------body-------------%>

       <%-- <img class="img" src="IMAGES/att.jpg"  width="500" height="500"/>--%>
  <div class="boody">
    <div class="container">
   <%-- <form id="form1" runat="server" class="form">--%>
       <form id="form">
       
           <h1 class="ams">Attedance <span style="color:deepskyblue" font-size:150>P</span>ortal</h1>
             <div class="txt">
               <div class="b">
                    <p class="admin">Login Panel</p>
              </div>
              <div class="login">
                <label>UserName:</label>
                <input type="text" id="name" name="name" size="20" placeholder="Enter your username" /><br /><br />
                <label>Password:</label>
                <input class="psd" type="password" id="Password" name="password" placeholder="Enter your password" /><br />
                <button  class="btn" type="button" value="submit" onclick="return  Validate()">Login</button><br />
                <a href="Home.aspx">Back to home</a>
            </div>
        </div>
    </form>
        </div>
      </div>
    
</asp:Content>
