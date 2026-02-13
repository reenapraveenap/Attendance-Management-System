<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="slidedemo.aspx.cs" Inherits="AMS.slidedemo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="Models/Scripts/slidedemo.js"></script>
    <link href="Models/Styles/slidedemo.css" rel="stylesheet" />
</head>
<body>
   <button id="slideButton">Slide Content</button>
    <div id="content">
        <!-- Your content goes here -->
        <p>This is the content that will slide.</p>
    </div>
</body>
</html>
