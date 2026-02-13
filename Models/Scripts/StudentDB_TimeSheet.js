

$(document).ready(function () {

    var selectedDates = [];

    $('#calendar').datepicker({
        inline: true,
        firstDay: 1,
        showOtherMonths: true,
        dayNamesMin: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'],
        /* minDate: -6,*/
        maxDate: 0, // Set the maximum selectable date to today

        beforeShowDay: function (date) {
            var currentDate = new Date();
            var oneWeekAgo = new Date(currentDate);
            oneWeekAgo.setDate(oneWeekAgo.getDate() - 6);

            // Block Sundays and dates beyond the last one week
            if (date.getDay() === 0 || date < oneWeekAgo || date > currentDate) {
                return [false, 'ui-datepicker-unselectable'];
            } else {
                var currentMonth = currentDate.getMonth();
                var currentYear = currentDate.getFullYear();

                if ($("#btnRelease").data("clicked")) {
                    if (date.getMonth() === currentMonth && date.getFullYear() === currentYear) {
                        if (date.getDate() === currentDate.getDate()) {
                            return [true, 'highlight-present-day highlight-selected-date'];
                        } else if (date < currentDate) {
                            if (selectedDates.includes(date.toDateString())) {
                                return [true, 'highlight-previous-day highlight-selected-date'];
                            } else {
                                return [true, 'highlight-month'];
                            }
                        } else {
                            return [false, 'ui-datepicker-unselectable highlight-future-day'];
                        }
                    } else {
                        return [false, 'ui-datepicker-unselectable'];
                    }
                } else {
                    return [true, ''];
                }
            }
        },

        //beforeShowDay: function (date) {
        //    var currentDate = new Date();
        //    var currentMonth = currentDate.getMonth();
        //    var currentYear = currentDate.getFullYear();


        //    if (date.getFullYear() < currentYear || (date.getFullYear() === currentYear && date.getMonth() < currentMonth)) {
        //        return [false, 'ui-datepicker-unselectable'];
        //    }

        //    if ($("#btnRelease").data("clicked")) {
        //        if (date.getMonth() === currentMonth && date.getFullYear() === currentYear) {
        //            if (date.getDay() === 0) {
        //                return [true, 'ui-datepicker-sunday'];
        //            } else if (date.getDate() === currentDate.getDate()) {
        //                return [true, 'highlight-present-day highlight-selected-date'];
        //            } else if (date < currentDate) {
        //                if (selectedDates.includes(date.toDateString())) {
        //                    return [true, 'highlight-previous-day highlight-selected-date'];
        //                } else {
        //                    return [true, 'highlight-month'];
        //                }
        //            } else {
        //                return [false, 'ui-datepicker-unselectable highlight-future-day'];
        //            }
        //        } else {
        //            return [false, 'ui-datepicker-unselectable'];
        //        }
        //    } else {
        //        return [true, ''];
        //    }
        //},

        onSelect: function (dateText, inst) {
            var selectedDate = new Date(dateText);
            var currentDate = new Date
            if (selectedDate.toDateString() === currentDate.toDateString()) {

                alert("Selected date is the present day: " + dateText);
            } else if (selectedDate < currentDate) {

                alert("Selected date is a previous day: " + dateText);


                selectedDates.push(selectedDate.toDateString());
            }
            //else {

            //    alert("Selected date is in the future: " + dateText);
            //}

            $.ajax({
                type: "post",
                url: "StudentDB_TimeSheet.aspx/InsertSelectedDate",
                contentType: "application/json;charset=utf-8",
                dataType: "json",
                async: false,
                data: JSON.stringify({ selectedDate: selectedDate }),
                success: function (response) {
                    // Handle the success response
                    var obj = JSON.parse(response.d);
                    alert(obj[0]["MSG"]);

                },
                error: function () {
                    alert("Error occurred while inserting the date into the database.");
                }
            });

            updateHighlights(inst);
        },

    });

    $("#btnDisableFuture").click(function () {
        var currentDate = new Date();
        $('#calendar').datepicker('option', 'maxDate', currentDate);
        // Ensure the styling is updated after changing options
        updateHighlights($('#calendar').data('datepicker'));
    });


    $("#btnSave").click(function () {
        if (selectedDates.length > 0) {
            alert("Selected dates saved: " + JSON.stringify(selectedDates));
        } else {
            alert("No dates selected.");
        }
    });

    function updateHighlights(inst) {
        $(inst.dpDiv).find('.ui-datepicker-days-cell a').removeClass('highlight-selected-date highlight-previous-day');
        selectedDates.forEach(function (date) {
            $(inst.dpDiv).find('.ui-datepicker-days-cell a').filter(function () {
                return $(this).text() === date;
            }).addClass('highlight-selected-date');
        });
        // Add color to the selected date
        $(inst.dpDiv).find('.ui-datepicker-days-cell a[data-handler="selectDay"]').each(function () {
            var dateText = $(this).text();
            if (selectedDates.includes(dateText)) {
                $(this).css('background-color', 'RED'); // Replace 'your-color' with the desired color
            }
        });
    }

    //$.ajax({
    //    type: "post",
    //    url: "AdminDB_Attendance.aspx/GetParticularDate",
    //    contentType: "application/json;charset=utf-8",
    //    dataType: "json",
    //    async:"false",

    //    /*data: JSON.stringify({ year: selectedYear, month: selectedMonth }),*/
    //    success: function (response) {
    //        // Handle the success response
    //        $('#calendar').datepicker('refresh');
    //        var obj = JSON.parse(response.d);
    //        /* alert(obj[0]["MSG"]);*/
    //    },
    //    error: function () {
    //        alert("error occurred");
    //    }
    //});
});




