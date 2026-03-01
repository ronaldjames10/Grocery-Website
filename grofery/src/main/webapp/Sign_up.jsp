<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Registration</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="sup.css">
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
<script>
    $(document).ready(function () {
        $("form[name='registrationForm']").submit(function (event) {
            event.preventDefault(); // Prevent the form from submitting
            console.log("Form submitted!");
            var valid = true;

            function showError(input, message) {
                var errorSpan = $("#" + input.attr("name") + "Error");
                if (!errorSpan.length) {
                    errorSpan = $("<span id='" + input.attr("name") + "Error' style='color: red;'>&nbsp;&#x2605; </span>");
                    input.parent().append(errorSpan);
                }
                errorSpan.html(message);
            }

            function validateInput(input, regex, errorMessage) {
                var value = input.val().trim();
                if (!value.match(regex)) {
                    showError(input, errorMessage);
                    valid = false;
                } else {
                    showError(input, "");
                }
            }

            // First Name and Last Name validation
            validateInput($("input[name='uname']"), /^[a-zA-Z]+$/, "Please enter a valid name.");

            // Email validation
            validateInput($("input[name='uemail']"), /^\S+@\S+\.\S+$/, "Please enter a valid email address.");

            // Phone number validation
            validateInput($("input[name='uphno']"), /^\d{10}$/, "Please enter a 10-digit phone number.");

            // Password and Confirm Password validation
            var password = $("input[name='upass']").val().trim();
            if (password.length < 8) {
                showError($("input[name='upass']"), "Password should be at least 8 characters long.");
                valid = false;
            } else {
                showError($("input[name='upass']"), "");
            }

            var confirmPassword = $("input[name='cpass']").val().trim();
            if (password !== confirmPassword) {
                showError($("input[name='cpass']"), "Password and Confirm Password do not match.");
                valid = false;
            } else {
                showError($("input[name='cpass']"), "");
            }

            if (valid) {
                // Check if email or phone already exists
                checkExistence('email', $("input[name='uemail']").val());
                checkExistence('phone', $("input[name='uphno']").val());
                // Uncomment the following line to submit the form after validation
                // $("form[name='registrationForm']").unbind('submit').submit();
            }
        });

        function checkExistence(type, value) {
            $.ajax({
                type: "POST",
                url: "CheckUser",
                data: { type: type, value: value },
                success: function (data) {
                    if (data === 'true') {
                        alert(type.charAt(0).toUpperCase() + type.slice(1) + ' already exists. Please use a different ' + type + '.');
                        window.location.href = 'Sign_up.jsp';
                    } else {
                        // If everything is valid, submit the form
                        $("form[name='registrationForm']").unbind('submit').submit();
                    }
                },
                error: function () {
                    console.error('Error checking ' + type + ' existence.');
                }
            });
        }
    });
</script>


</head>
<body>
    <div class="container">
        <h3>Sign-up/Registration</h3>
        <div class="form-container">
            <form name="registrationForm" action="Register" method="post">
                <div class="input-name">
                    <i class="fa fa-user-circle" aria-hidden="true"></i>
                    <input type="text" placeholder="Enter your First Name" name="uname" class="name">
                    <span>
                        <input type="text" placeholder="Enter your Last Name" name="lname" class="name">
                    </span>
                </div>
                <span id="unameError"></span>

                <div class="input-name">
                    <i class="fa fa-envelope-square" aria-hidden="true"></i>
                    <input type="email" placeholder="Enter your E-mail" name="uemail" class="name">
                </div>
                <span id="uemailError"></span>
                <span>
                    <i class="fa fa-calendar" aria-hidden="true"></i> Date of Birth
                    <input type="date" name="udob" class="name">
                </span>

                <div class="input-name">
                    <i class="fa fa-address-book-o" aria-hidden="true"></i>
                    <label>Phone No:</label>
                    <select>
                        <option>IN(+91)</option>
                    </select>
                    <span>
                        <input type="number" name="uphno" class="name">
                    </span>
                </div>
                <span id="uphnoError"></span>

                <div class="input-name">
                    <i class="fa fa-male" aria-hidden="true"></i> Gender:
                    <label class="radio-label">
                        <input type="radio" name="ugen" class="name">
                        Male
                    </label>
                    <label class="radio-label">
                        <input type="radio" name="ugen" class="name">
                        Female
                    </label>
                    <label class="radio-label">
                        <input type="radio" name="ugen" class="name">
                        Others
                    </label>
                </div>

                <div class="input-name">
                    Enter Your Password
                    <input type="password" placeholder="Enter your password" name="upass" class="name">
                </div>
                <span id="upassError"></span>

                <div class="input-name">
                    Confirm Your Password
                    <input type="password" placeholder="Confirm Your Password" name="cpass" class="name">
                </div>
                <span id="cpassError"></span>

                <div class="input-name">
                    <select class="security">
                        <option>Choose a Security Question</option>
                        <option>What is your mother's maiden name?</option>
                        <option>What is the name of your first pet?</option>
                        <option>What was your high school mascot?</option>
                        <option>In which city were you born?</option>
                        <option>What is your favorite book/movie/song?</option>
                        <option>What is your favorite vacation destination?</option>
                        <option>Who was your childhood best friend?</option>
                        <option>What is your favorite sports team?</option>
                        <option>What is your favorite food or restaurant?</option>
                        <option>What is your least favorite chore?</option>
                    </select>
                </div>

                <div class="input-name">
                    <label>Answer:</label><br>
                    <input type="text" placeholder="Answer" class="name" name="uanswer">
                </div>

                <div class="input-name">
                    <input type="checkbox" class="chkbtn">
                    <label>I accept the terms and conditions.</label>
                </div>

                <div class="input-name">
                    <input type="submit" class="button" value="Register">
                </div>
            </form>
        </div>
    </div>
</body>
</html>
