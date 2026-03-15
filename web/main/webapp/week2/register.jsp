<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>User Registration</title>
    <!-- 引入 jQuery (用于简化验证逻辑) -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .form-group { margin-bottom: 15px; }
        label { display: inline-block; width: 120px; font-weight: bold; }
        input[type="text"], input[type="password"], input[type="email"], input[type="date"] {
            width: 250px; padding: 8px; border: 1px solid #ccc; border-radius: 4px;
        }
        .error { color: red; font-size: 12px; margin-left: 10px; display: none; }
        input.error-border { border-color: red; }
        button { padding: 10px 20px; background-color: #28a745; color: white; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #218838; }
    </style>
</head>
<body>

<h2>User Registration Form</h2>

<!--
  任务 2 提示：这里 method="POST"
  当点击提交时，请求方法将是 POST
-->
<form id="registerForm" action="process_register.jsp" method="POST">

    <!-- Username -->
    <div class="form-group">
        <label for="username">Username:</label>
        <input type="text" id="username" name="username">
        <span id="usernameError" class="error">Username is required!</span>
    </div>

    <!-- Password -->
    <div class="form-group">
        <label for="password">Password:</label>
        <input type="password" id="password" name="password">
        <span id="passwordError" class="error">Password must be at least 8 characters!</span>
    </div>

    <!-- Email -->
    <div class="form-group">
        <label for="email">Email:</label>
        <input type="text" id="email" name="email">
        <span id="emailError" class="error">Invalid email format!</span>
    </div>

    <!-- Birthdate (使用 type="date" 浏览器自带选择器，但我们需要验证格式) -->
    <div class="form-group">
        <label for="birthdate">Birthdate:</label>
        <input type="text" id="birthdate" name="birthdate" placeholder="yyyy-dd-mm">
        <span id="birthdateError" class="error">Format must be yyyy-dd-mm!</span>
    </div>

    <!-- Gender (Radio Buttons) -->
    <div class="form-group">
        <label>Gender:</label>
        <input type="radio" name="gender" value="male" checked> Male
        <input type="radio" name="gender" value="female"> Female
    </div>

    <!-- Submit Button -->
    <button type="submit">Register</button>
</form>

<script>
    $(document).ready(function() {
        $('#registerForm').submit(function(event) {
            // 阻止表单默认提交，先进行验证
            event.preventDefault();

            let isValid = true;

            // 1. 验证 Username (必填)
            let username = $('#username').val().trim();
            if (username === "") {
                $('#usernameError').show();
                $('#username').addClass('error-border');
                isValid = false;
            } else {
                $('#usernameError').hide();
                $('#username').removeClass('error-border');
            }

            // 2. 验证 Password (必填且 >= 8 字符)
            let password = $('#password').val();
            if (password.length < 8) {
                $('#passwordError').show();
                $('#password').addClass('error-border');
                isValid = false;
            } else {
                $('#passwordError').hide();
                $('#password').removeClass('error-border');
            }

            // 3. 验证 Email (正则表达式)
            let email = $('#email').val().trim();
            let emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                $('#emailError').show();
                $('#email').addClass('error-border');
                isValid = false;
            } else {
                $('#emailError').hide();
                $('#email').removeClass('error-border');
            }

            // 4. 验证 Birthdate (格式 yyyy-dd-mm)
            // 注意：题目要求 yyyy-dd-mm，这不是标准日期格式，所以用正则严格匹配
            let birthdate = $('#birthdate').val().trim();
            // 正则解释：4位数字 - 2位数字 - 2位数字
            let dateRegex = /^\d{4}-\d{2}-\d{2}$/;

            if (!dateRegex.test(birthdate)) {
                $('#birthdateError').show();
                $('#birthdate').addClass('error-border');
                isValid = false;
            } else {
                // 额外检查：虽然格式对，但可以简单检查一下月份和日期范围 (可选)
                // 这里仅做格式验证以满足作业要求
                $('#birthdateError').hide();
                $('#birthdate').removeClass('error-border');
            }

            // 如果所有验证通过，则提交表单
            if (isValid) {
                alert("Validation Successful! Submitting form...");
                // 手动提交表单
                this.submit();
            }
        });
    });
</script>

</body>
</html>