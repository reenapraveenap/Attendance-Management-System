<%@ Page Title="" Language="C#" MasterPageFile="~/Views/StudentDashBoardMaster.Master" AutoEventWireup="true" CodeBehind="StudentDB_MyProfile.aspx.cs" Inherits="AMS.Views.StudentDB_MyProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="../Models/Scripts/StudentDB_MyProfile.js"></script>

    <link href="../Models/Styles/StudentDB_MyProfile.css" rel="stylesheet" />

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

  <%--  <form runat="server">--%>

        <div class="container" runat="server" id="studentDetails">
            <fieldset>
                <legend>Student Information</legend>
                <div class="side">
                    <div class="right">

                        <div class="label">
                            <asp:Label runat="server" Text="FullName:" ForeColor="Black" CssClass="bold-label"></asp:Label>
                            <asp:Label runat="server" ID="lblName"></asp:Label>
                        </div>
                        <div class="label">
                            <asp:Label runat="server" Text="Email:" ForeColor="Black"></asp:Label>
                            <asp:Label runat="server" ID="lblEmail"></asp:Label>
                        </div>
                        <div class="label">
                            <asp:Label runat="server" Text="Phone Number:" ForeColor="Black"></asp:Label>
                            <asp:Label runat="server" ID="lblPhoneNumber"></asp:Label>
                        </div>
                        <div class="label">
                            <asp:Label runat="server" Text="Date of Birth:" ForeColor="Black"></asp:Label>
                            <asp:Label runat="server" ID="lblDOB"></asp:Label>
                        </div>
                    </div>

                    <div class="left">
                        <div class="label">
                            <asp:Label runat="server" Text="Branch:" ForeColor="Black"></asp:Label>
                            <asp:Label runat="server" ID="lblBranch"></asp:Label>
                        </div>
                        <div class="label">
                            <asp:Label runat="server" Text="City:" ForeColor="Black"></asp:Label>
                            <asp:Label runat="server" ID="lblCity"></asp:Label>
                        </div>
                        <div class="label">
                            <asp:Label runat="server" Text="Pin Code:" ForeColor="Black"></asp:Label>
                            <asp:Label runat="server" ID="lblPinCode"></asp:Label>
                        </div>
                        <div class="label">
                            <asp:Label runat="server" Text="Gender:" ForeColor="Black"></asp:Label>
                            <asp:Label runat="server" ID="lblGender"></asp:Label>
                        </div>

                    </div>
                </div>
            </fieldset>
        </div>
 <%--   </form>--%>

</asp:Content>
