function Validate() {
    var fullname = $("#Fullname").val();
    var username = $("#Username").val();
    var email = $("#email").val();
    var emailRegex = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
    var allowedTLDs = ["com", "dev", "in", "org", "net"];
    var PhoneNumber = $("#PhoneNumber").val();
    var dob = $("#dob").val();
    var dobRegex = /^\d{4}-\d{2}-\d{2}$/;
   /* var dobRegex = /^(?:\d{4}-\d{2}-\d{2}|\d{2}\/\d{2}\/\d{4})$/;*/
    var branch = $("#branch").val();
    var city = $("#city").val();
    var pinCode = $("#pinCode").val();
    var Password = $("#Password").val();
    var ConfrimPassword = $("#confrimPassword").val();
    var gender = $("input[name='gender']:checked").val();
    /* var gender = "M";*/

    /* ------fullname----*/

    if (fullname === "") {
        alert("please enter full name");
        $("#Fullname").focus();
        $("#Fullname").css("border-color", "red");
        return false;
    }
    else if (fullname.match(/\d/)) {
        alert("please enter only characters");
        $("#Fullname").css("border-color", "red");
        return false;
    }

    else if (fullname.length < 3) {
        alert("please enter atleast 3 characters ");
        $("#Fullname").css("border-color", "red");
        return false;
    }
    else if (fullname.length >= 15) {
        alert("Name should not exceed 15 characters");
        $("#Fullname").css("border-color", "red");
        return false;
    }
    else {
        $("#Fullname").css("border-color", "green");
    }

    /*-------uername------*/
    if (username === "") {
        alert("Please Enter Username");
        $("#Username").focus();
        $("#Username").css("border-color", "red");
        return false;
    }

    else if (username.length < 3) {
        alert("Please enter atleast 3 characters ");
        $("#Username").css("border-color", "red");
        return false;
    }
    else if (username.length > 15) {
        alert("Username should not exceed 15 characters");
        $("#Username").css("border-color", "red");
        return false;
    }
    // Check if the username contains at least one alphabet, one special character, and one digit
    if (!/[a-zA-Z]/.test(username) || !/[0-9]/.test(username) || !/[!@#$%^&*()_+{}\[\]:;<>,.?~\\-]/.test(username)) {
        alert("Username contains at least one alphabet, one special character, and one digit");
        return false;
    }
    else {
        $("#Username").css("border-color", "green");
    }
    /* -----email-----*/
    if (email == "" || email == null) {
        alert("Please enter your Email address");
        $("#email").focus();
        $("#email").css("border-color", "red");
        $("#email").css("border-color", "red");
        return false;
    }
    else {
        // Extract the TLD from the email address
        var tld = email.split('.').pop().toLowerCase();

        // Check if the TLD is in the allowed list
        if (allowedTLDs.indexOf(tld) === -1) {
            alert("Please enter a valid Email address.");
            $("#email").css("border-color", "red");
            return false;
        }

        //else if (!email.match(emailRegex)) {
        //    alert("Please enter a valid email address.");
        //    $("#email").css("border-color", "red");
        //    return false;
        //}
        else {
            $("#email").css("border-color", "green");
        }
    }

    /*------- PhoneNumber-----*/
    if (PhoneNumber == "") {
        alert("please enter your phone number");
        $("#PhoneNumber").focus();
        $("#PhoneNumber").css("border-color", "red");
        return false;
    }
    else if (PhoneNumber.length != 10) {
        alert("please enter atleast 10 characters ");
        $("#PhoneNumber").css("border-color", "red");
        return false;
    }
    else if (!PhoneNumber.match(/^[[9|8|7|6]\d/)) {
        alert("Phone number should start with 9,8,7 or 6.");
        $("#PhoneNumber").css("border-color", "red");
        return false;
    }
   
    else if (!PhoneNumber.match(/^\d+$/)) {
        alert("Phone number should only contains digits");
        $("#PhoneNumber").css("border-color", "red");
        return false;
    }
    else {
        $("#PhoneNumber").css("border-color", "green");
    }

    /* -----dob----*/

    var today = new Date();
    if (dob == "" || dob == null) {
        alert("Please enter your date of birth");
        $("#dob").focus();
        $("#dob").css("border-color", "red");
        return false;
    } else if (!dob.match(dobRegex)) {
        alert("Please enter a valid date of birth in the format YYYY-MM-DD.");
        $("#dob").css("border-color", "red");
        return false;
    }
    var dateOfBirth = new Date(dob);
    var age = today.getFullYear() - dateOfBirth.getFullYear();
    var monthDiff = today.getMonth() - dateOfBirth.getMonth();
    if (monthDiff < 0 || (monthDiff == 0 && today.getDate() < dateOfBirth.getDate())) {
        age--;
    }
    else if (dob == "") {
        alert("please enter your date of brith");
        $("#dob").focus();
        $("#dob").css("border-color", "red");
        return false;
    }
    else if (dateOfBirth > today) {
        alert("Invalid date of brith");
        $("#dob").focus();
        $("#dob").css("border-color", "red");
        return false;
    }
    else if (age < 10 || age > 30) {
        alert("The age should be between 18 and 30 years");
        $("#dob").focus();
        $("#dob").css("border-color", "red");
        return false;
    }
    else {
        $("#dob").css("border-color", "green");
    }

    /*-----branch----*/
    if (branch === "select branch") {
        alert("please enter your branch");
        $("#branch").focus();
        $("#branch").css("border-color", "red");
        return false;
    }
    else {
        $("#branch").css("border-color", "green");
    }

    /*----city---*/
    if (city == "") {
        alert("please enter your city");
        $("#city").focus();
        $("#city").css("border-color", "red");
        return false;
    }
    else if (!city.match(/^[a-zA-Z\s-]+$/)) {
        alert("please enter a valid city name.");
        $("#city").css("border-color", "red");
        return false;
    }
    else {
        $("#city ").css("border-color", "green");
    }
    /*-----pincode-----*/
    if (pinCode == "") {
        alert("please enter your pincode");
        $("#pinCode").focus();
        $("#pinCode").css("border-color", "red");
        return false;
    }
    else if (!pinCode.match(/^\d{6}$/)) {
        alert("Please enter a valid 6-digit PIN code.");
        $("#pinCode").css("border-color", "red");
        return false;
    }
    else {
        $("#pinCode").css("border-color", "green");
    }


    /*-----Password-----*/
    if (Password == "") {
        alert("please enter password");
        $("#Password").focus();
        $("#Password").css("border-color", "red");
        return false;
    }
    else if (!Password.match(/[A-z]/)) {
        alert("Password must contain a Upper case characters.");
        return false;
    }
    else if (!Password.match(/[0-9]/)) {
        alert("Password must contain a digits");
        return false;
    }
    else if (!Password.match(/[a-z]/)) {
        alert("Password must contain a Lower case characters.");
        return false;
    }
    else if (!Password.match(/[!@#$%^&*]/)) {
        alert("Password must contain a special characters.");
        return false;
    }
    else {
        $("#Password").css("border-color", "green");
    }
    /*-----confrimpassword-----*/
    if (ConfrimPassword == "") {
        alert("please enter your confrim password");
        $("#confrimPassword").focus();
        $("#confrimPassword").css("border-color", "red");
        return false;
    }
    else if (Password != ConfrimPassword) {
        alert("Password must equal with confrim password");
        return false;
    }
    else {
        $("#confrimPassword").css("border-color", "green");
    }
    /* --------gender--------*/
    if (!gender) {
        alert("please select your gender");
        return false;
    }
    /* ------file------*/
    var upload = $("#fileinput")[0].files[0];
    var upload = $("#fileinput").val();
    if (upload == null || upload === "") {
        alert("Please upload a file");
        return false;
    }

   /* ------------uploading file-----------*/

    var formData = new FormData();
    formData.append('file', $("#fileinput")[0].files[0]);

    $.ajax({
        url: 'Handler1.ashx',
        type: 'POST',
        data: formData,
        processData: false,
        contentType: false,
        success: function (response) {
            alert("File uploaded successfully.");
            
        },
        error: function (error) {
            alert('Error uploading file: ' + error.statusText);
        }
    });

    /* -------------Ajaxs for inserting data------------*/

    var data = {};
    data.fullname = fullname;
    data.username = username;
    data.email = email;
    data.PhoneNumber = PhoneNumber;
    data.dob = dob;
    data.branch = branch;
    data.city = city;
    data.pinCode = pinCode;
    data.Password = Password;
    data.gender = gender;
    data.upload = upload;


    $.ajax({
        type: "POST",
        url: "Registration.aspx/InsertData",
        data: JSON.stringify({ data: data }),
        datatype: "JSON",
        contentType: "application/Json",
        success: function (res) {
            var obj = JSON.parse(res.d);
            if (obj[0] != null) {
                if (obj[0].FLAG == 1) {
                    alert(obj[0].MSG);
                    window.location = "Login.aspx";
                   /* window.location = "OTPvalidation.aspx";*/
                    var form = $("#form");
                    form[0].reset();
                    
                }
                else {
                    alert(obj[0].MSG);
                }
            }
            
        },
        error: function (err) {
            alert(err);
        }
    });

}



//$('#showPass').on('click', function () {
//    var passInput = $("#password");

//    if (passInput.attr('type') === 'password') {
//        passInput.attr('type', 'text');
//    } else {
//        passInput.attr('type', 'password');
//    }
//});



//$("#ShowConfimpassword").on('click', function () {
//    var confirmPassword = $("#confirmPassword");
//    if (confirmPassword.attr('type') === "password") {
//        confirmPassword.attr('type', 'text');
//    } else {
//        confirmPassword.attr('type', 'password');
//    }
//});


/*----------------dropdown branch get data-----------*/


$(document).ready(function () {
    var drop_Branch = $("#branch");
    $.ajax({
        type: "POST",
        url: "Registration.aspx/GetBranch",//regitration is webmethod name
        /* data: '{emp:' + JSON.stringify(employee) + '}', // Pass the variable name emp here*/
        //data="
        contentType: "application/json; charset=utf-8",
        datatype: "Json",
        success: function (data) {

            if (data.d != "" || undefined) {
                drop_Branch.append("<option values" + "0" + ">" + "select branch" + "</option>");
                var res = JSON.parse(data.d);
                $.each(res, function (index, value) {
                    drop_Branch.append("<option value" + value.Branch_ID + ">" + value.BRANCH_NAME + "</optional>");
                });
            }
            else {
                alret("No data found");
            }
        },
        error: function (err) {
            alret("Something went Wrong")
        }


    });
});


/*-----------phonenumber keylock--------------*/

    function validatefun(event) {
        var charcode = (event.which) ? event.which : event.keyCode;
        if (charcode > 31 && (charcode < 48 || charcode > 57)) {
            event.preventDefault();
        }
        return true;
}

/*-----------alphabets keylock-----------*/
function ValidateAlphabets(event) {
    var charcode = (event.which) ? event.which : event.keyCode;
    //block the 0-9 disits 48-57,32 spaces,
   
    if ((charcode >= 48 && charcode <= 57) || (charcode >= 33 && charcode <= 47) || (charcode >= 58 && charcode <= 64) || (charcode >= 91 && charcode <= 96) || (charcode >= 123 && charcode <= 126)) {
        event.preventDefault();
    }
    return true;
}



//------------uploading file using handler----------

function uploadFile() {

    
}



