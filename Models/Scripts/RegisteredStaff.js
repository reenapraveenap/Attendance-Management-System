$(document).ready(function () {
    $.ajax({
        type: "POST",
        url: "RegisteredStaff.aspx/GetStaffData", // Adjust the URL based on your page's path
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            var dataSet = JSON.parse(response.d);
            var dataTable = dataSet['Table'];

            $('#ListOfStaff').DataTable({
                data: dataTable,
                columns: [
                    { "data": "FullName" },
                    { "data": "UserName" },
                    { "data": "Email" },
                    { "data": "PhoneNumber" },
                    { "data": "DOB" },
                    { "data": "Branch" },
                    { "data": "City" },
                    { "data": "Pincode" },
                    { "data": "Password" },
                    { "data": "Gender" },
                    { "data": "ProfilePicture" }

                ]
            });

        },
        error: function () {
            alert("Error fetching data.");
        }
    });
});


$(document).ready(function () {
    $("#menuButton").click(function () {
     /*   $("#ListOfStaff").animate({ right: '250px' });*/
        var contentWidth = $(".datatable").width();
        var targetLeft = parseInt($(".datatable").css('left'), 10) === 0 ? -contentWidth / 2.6 : 0;

        $(".datatable").animate({
            left: targetLeft
        }, 300);

    });
});



