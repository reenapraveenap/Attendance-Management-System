<%@ Page Title="" Language="C#" MasterPageFile="~/Views/StudentDashBoardMaster.Master" AutoEventWireup="true" CodeBehind="StudentDashBoard.aspx.cs" Inherits="AMS.Views.StudentDashBoard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="../Models/Scripts/CDN.js"></script>

    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.10.24/css/jquery.dataTables.css">

    <script type="text/javascript" charset="utf8" src="https://cdn.datatables.net/1.10.24/js/jquery.dataTables.js"></script>

    <script src="../Models/Scripts/StudentDashBoard.js"></script>

    <link href="../Models/Styles/AdminDashboard.css" rel="stylesheet" />

    <style>
        .welcome_db {
            width: 62%;
            height: 400px;
            margin-left: 400px;
            margin-top: 80px;
            background-color: #033d4a;
            color: white;
            border-radius: 15px;
        }

        /*.w_db {
            position: relative;
            top: 50px;*/
        /* text-align: center;*/
        /*}*/

        /*.welcome_db {*/
        /*  background-image: url('../images/dashboard.png');*/
        /*width: 900px;
            background-repeat: no-repeat;
            background-size: cover;
            height: 300px;
            left: 250px;
            border-radius: 15px;
            display: none;
            transform: translate(-50%, -50%);
            margin-left: 800px;
            margin-top: 350px;
        }*/

        .w_db {
            color: white;
            padding: 50px 100px;
            position: relative;
            bottom: 150px;
            /*  margin-top: 100px;*/
        }

        .aim1_db {
            color: powderblue;
            font-family: 'Microsoft Sans Serif';
            font-size: 30px;
            margin-left: 70px;
            position: relative;
            bottom: 100px;
        }

        .aim2_db {
            color: powderblue;
            font-family: Britannic;
            font-size: 30px;
            margin-left: 100px;
            position: relative;
            bottom: 100px;
        }

        .aim3_db {
            color: #b07e09;
            font-family: cursive;
            font-size: 40px;
            margin-left: 70px;
            position: relative;
            bottom: 100px;
        }

        #boxicon {
            color: white;
            position: relative;
            left: 500px;
            top: 150px;
            bottom:100px;
            font-size: 155px;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <section class="section_db">
        <div class="welcome_db">
            <%--//<span class="close" id="close-button" ">&times;</span>--%>
            <%-- <img class="close" src="../Models/Images/dashboard.png" width="20" height="20" onclick="return closes()" />--%>
            <i id="boxicon" class='bx bxs-user-check'></i>
            <h1 class="w_db">WELCOME TO ATTENDANCE MANAGEMENT SYSTEM</h1>
            <p class="aim1_db">Consistence Attendance</p>
            <p class="aim2_db">leads to the </p>
            <p class="aim3_db">Academic Excellance </p>
        </div>
    </section>


    <%-----------------body---------------%>

    <%----------------hidden--------------%>
    <section class="section">
        <div class="welcome">
            <%--//<span class="close" id="close-button" ">&times;</span>--%>
            <%-- <img class="close" src="../Models/Images/dashboard.png" width="20" height="20" onclick="return closes()" />--%>
            <p class="close"><i class='bx bx-x' onclick="return closes()"></i></p>
            <h1 class="w">WELCOME TO ATTENDANCE MANAGEMENT SYSTEM</h1>
            <p class="aim1">Consistence Attendance</p>
            <p class="aim2">leads to the </p>
            <p class="aim3">Academic Excellance </p>
        </div>
    </section>



</asp:Content>
