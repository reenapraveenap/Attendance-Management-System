<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="venkat.aspx.cs" Inherits="AMS.Views.venkat" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
   <!-- Add these to your ASP.NET Web Forms page -->
<link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css"/>
<script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
    <style>
        .highlighted {
            background-color: green !important;
            color: white;
        }
    </style>
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
    <script>
        $(document).ready(function () {
            // Initialize the datepicker
            $("#datepicker").datepicker({
                onSelect: function (dateText, inst) {
                    // Highlight the selected date
                    $(this).find('.ui-state-active').addClass('highlighted');
                }
            });
        });
    </script>
</head>
<body>
  <form id="form1" runat="server">
        <div>
            <!-- Datepicker input -->
            <input type="text" id="datepicker" />

            <!-- Additional content if needed -->

        </div>
    </form>
</body>
</html>
