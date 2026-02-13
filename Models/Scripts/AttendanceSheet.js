$(document).ready(function () {
    const now = new Date();
    let currentMonthView = new Date();

    $("#prevMonth").click(function () {
        if (currentMonthView.getMonth() === now.getMonth()) {
            // If the current month is viewed, do not allow going to past months
            return;
        }
        currentMonthView.setMonth(currentMonthView.getMonth() - 1);
        renderCalendar(currentMonthView);
    });

    $("#nextMonth").click(function () {
        currentMonthView.setMonth(currentMonthView.getMonth() + 1);
        renderCalendar(currentMonthView);
    });

    renderCalendar(currentMonthView);

    function renderCalendar(date) {
        const calendarDays = $("#calendarDays");
        calendarDays.empty();
        const currentMonth = date.toLocaleString("default", { month: "long" });
        const currentYear = date.getFullYear();
        $("#currentMonth").text(currentMonth + " " + currentYear);
        const firstDay = new Date(date.getFullYear(), date.getMonth(), 1);
        const lastDay = new Date(date.getFullYear(), date.getMonth() + 1, 0);
        const daysInMonth = lastDay.getDate();
        const startingDay = firstDay.getDay();

        for (let i = 0; i < startingDay; i++) {
            calendarDays.append('<div class="day"></div>');
        }

        for (let day = 1; day <= daysInMonth; day++) {
            const dayElement = $('<div class="day">' + day + '</div>');
            calendarDays.append(dayElement);
        }
        // Call changeDayColor here
        // changeDayColor('lightgreen', startingDay);
    }
});