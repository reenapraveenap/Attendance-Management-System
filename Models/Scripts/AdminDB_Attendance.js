


$(document).ready(function () {
    // Initialize datepicker
    $('#calendar').datepicker({
        inline: true,
        firstDay: 1,
        showOtherMonths: true,
        dayNamesMin: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'],
        beforeShowDay: function (date) {
            var currentDate = new Date();
            var currentMonth = currentDate.getMonth();
            var currentYear = currentDate.getFullYear();

            // Check if the release button is clicked
            if ($("#btnRelease").data("clicked")) {
                // Your logic for the release button
                // For example, you can update the beforeShowDay function to apply different styles
                if (date.getMonth() === currentMonth && date.getFullYear() === currentYear) {
                    // Check if it's a Sunday
                    if (date.getDay() === 0) {
                        return [true, 'ui-datepicker-sunday'];
                    } else {
                        return [true, 'highlight-month'];
                    }
                } else {
                    // Day is in another month
                    return [true, 'ui-datepicker-other-month'];
                }
            } else {
                // Default logic when the release button is not clicked
                return [true, ''];
            }
        }
    });

    // Button click event for the release button
    $("#btnRelease").click(function () {
        // Set a data attribute to indicate that the release button is clicked
        $(this).data("clicked", true);
      
        // Refresh the datepicker to apply the changes
        $('#calendar').datepicker('refresh');
        var selectedDate = $('#calendar').datepicker('getDate');
        var selectedYear = selectedDate.getFullYear();
        var selectedMonth = selectedDate.getMonth() + 1; // Months are zero-based

        // AJAX request
        $.ajax({
            type: "POST",
            url: "AdminDB_Attendance.aspx/ReleaseMonth_Insert",
            contentType: "application/json;charset=utf-8",
            dataType: "json",
            async:false,
            data: JSON.stringify({ year: selectedYear, month: selectedMonth }),
            success: function (response) {
                // Handle the success response
                $('#calendar').datepicker('refresh');
                var obj = JSON.parse(response.d);
                alert(obj[0]["MSG"]);
            },
            error: function (e) {
                alert("error occurred");
            }

             
        });
    });
});



