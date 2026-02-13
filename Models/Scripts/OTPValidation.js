
function Validate() {
    var name = $("#txtName").val();
    var phonenumber = $("#txtPhonenumber").val();

    $.ajax({
        type: "post",
        url: "OTPvalidation.aspx/InsertStudentVerification",
        contentType: "application/json; charset=utf-8",
        data: JSON.stringify({ name: name, phonenumber: phonenumber}),
        dataType: "json",
        success: function (response) {
            try {
                var obj = JSON.parse(response.d);
                var message = obj[0].msg;
                alert(message);
            }
            catch (e) {
                alert("Error parsing JSON response");
            }
        },
        error: function () {
            alert("Error occured");
        }
    });
}

function Verify() {
  /*  var phonenumber = $("#txtPhonenumber").val();*/
    var SentOTP = $("#txtOTP").val();

    $.ajax({
        type: "post",
        url: "OTPvalidation.aspx/GetOTP",
        contentType: "application/json; charset=utf-8",
        data: JSON.stringify({ SentOTP: SentOTP }),//KEY:VALUE
        dataType: "json",
        success: function (response) {
                var obj = JSON.parse(response.d);
            //if (txtOTP == obj[0].SentOTP) {
            //    alert("Student verification Sucessful");
            //}
            //else {
            //    alert("Student verification failed.Please enter correct OTP that has been sent!");
            //}
            alert(obj[0]["MSG"]);
        },
        error: function (e) {
            alert(e);
        }
    });
}