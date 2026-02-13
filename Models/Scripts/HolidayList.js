$(document).ready(function () {
    $.ajax({
        type: "POST",
        url: "HolidayList.aspx/GetHolidayList", // Adjust the URL based on your page's path
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            var dataTable = JSON.parse(response.d);
            $('#ListOfHolidays').DataTable({
                data: dataTable,
                columns: [
                    { "data": "Sl_No" },
                    { "data": "Occasion" },
                    { "data": "Day" },
                    { "data": "Date" },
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



