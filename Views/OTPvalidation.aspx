<%@ Page Title="" Language="C#" MasterPageFile="~/Views/MasterPage.Master" AutoEventWireup="true" CodeBehind="OTPvalidation.aspx.cs" Inherits="AMS.Views.OTPvalidation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>

    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>

    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    
    <script src="../Models/Scripts/OTPValidation.js"></script>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- The Modal -->

    <div class="container">
        <h2>Student verification</h2>
         <input type="text" id="txtName" runat="server" placeholder="Enter your Name" readonly />
        <input type="text" id="txtPhonenumber" runat="server" placeholder="Enter your phonenumber" maxlength=10 readonly/>
        <!-- Trigger the modal with a button -->
        <button type="button" class="btn btn-info btn-lg" data-toggle="modal" data-target="#myModal" onclick="return Validate();">Submit</button>

        <!-- Modal -->
        <div class="modal fade" id="myModal" role="dialog">
            <div class="modal-dialog">

                <!-- Modal content-->
                <div class="modal-content">
                    <div class="modal-header">
                        <div class="left" style="margin-left:420px;">
                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                        </div>
                    </div>
                    <div class="modal-body">
                         <h4 class="modal-title" >For verification enter OTP</h4>
                        <input type="password" id="txtOTP" placeholder="Enter OTP" />
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-default" data-dismiss="modal" onclick="return Verify();">Click</button>
                    </div>
                </div>

            </div>
        </div>

    </div>


</asp:Content>
