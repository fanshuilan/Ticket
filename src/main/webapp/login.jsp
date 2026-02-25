<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!doctype html>
<html lang="zh" class="no-js">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>登录</title>
    <link rel="shortcut icon" type="image/x-icon" href="${pageContext.request.contextPath}/static/image/ico.png" media="screen" />
    <!-- 使用官方 CDN -->
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.8.0/css/all.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/reset.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/layuiadmin/layui/css/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/layuiadmin/style/login.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/public.css">
    <script src="${pageContext.request.contextPath}/static/public/jquery-3.5.1.js"></script>
    <style>
        #log_registered {
            display: none;
        }
        /* 最简单的图标样式 */
        .fieldset {
            position: relative;
            margin-bottom: 20px;
        }
        .fieldset i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #9BB7D4;
            font-size: 18px;
            z-index: 10;
        }
        .fieldset input {
            width: 100%;
            height: 50px;
            padding-left: 45px !important;
            border: 1px solid #E2E8F0;
            border-radius: 12px;
            box-sizing: border-box;
        }
        .captcha-row {
            display: flex;
            gap: 10px;
            align-items: center;
        }
        .captcha-row input {
            flex: 1;
            padding-left: 15px !important;
        }
        .captcha-row img {
            height: 50px;
            border-radius: 8px;
        }
        .submit-btn {
            width: 100%;
            height: 50px;
            background-color: #9BB7D4;
            color: white;
            border: none;
            border-radius: 25px;
            font-size: 16px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 0;
            margin: 0;
            box-sizing: border-box;
            -webkit-appearance: none;
            appearance: none;
            font-weight: 500;
            transition: all 0.25s ease;
        }

        .submit-btn:hover {
            background-color: #7FA2C3;
            transform: translateY(-2px);
            box-shadow: 0 8px 18px rgba(127, 162, 195, 0.3);
        }

        .checkbox-row {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .checkbox-row input {
            width: auto;
            height: auto;
        }
    </style>
</head>
<body>
<div class="bg-back"></div>
<div class="cd-user-modal is-visible">
    <div class="cd-user-modal-container">
        <ul class="cd-switcher">
            <li style="cursor: pointer"><a id="a" onclick="registered1()" class="selected">账号密码登录</a></li>
            <li style="cursor: pointer"><a id="b" onclick="registered2()">注册</a></li>
        </ul>

        <!-- 登录表单 -->
        <div id="cd-login" class="is-visible is-selected">
            <form class="cd-form" action="${pageContext.request.contextPath}/login" method="post">
                <!-- 账户名 -->
                <div class="fieldset" style="position: relative;">
                    <i class="fas fa-user input-icon"></i>
                    <input class="full-width has-padding has-border" id="username" type="text" name="username" placeholder="请输入账户名" value="">
                </div>

                <!-- 密码 -->
                <div class="fieldset" style="position: relative;">
                    <i class="fas fa-lock input-icon"></i>
                    <input class="full-width has-padding has-border" id="password" type="password" name="password" placeholder="请输入密码" value="123456">
                </div>

                <!-- 验证码 -->
                <div class="fieldset captcha-row">
                    <input class="has-padding has-border" id="captcha" type="text" name="captcha" placeholder="请输入验证码">
                    <img src="${pageContext.request.contextPath}/captcha" alt="验证码">
                </div>

                <!-- 记住密码 -->
                <div class="fieldset" style="display: flex; align-items: center; gap: 8px;">
                    <input type="checkbox" id="remember-me" checked name="remember-me" value="true" style="width: auto; height: auto; margin: 0;">
                    <label for="remember-me" style="color: #718096; font-size: 14px;">记住密码</label>
                </div>

                <!-- 登录按钮 - 改为button标签 -->
                <div class="fieldset">
                    <button class="full-width submit-btn" type="submit">登录</button>
                </div>
            </form>
        </div>

        <!-- 注册表单 -->
        <div id="log_registered" class="is-visible is-selected">
            <form class="cd-form" action="${pageContext.request.contextPath}/user/registered" method="post">
                <!-- 账户名 -->
                <div class="fieldset" style="position: relative;">
                    <i class="fas fa-user input-icon"></i>
                    <input class="full-width has-padding has-border" type="text" name="userName" placeholder="请输入账户名">
                </div>

                <!-- 密码 -->
                <div class="fieldset" style="position: relative;">
                    <i class="fas fa-lock input-icon"></i>
                    <input class="full-width has-padding has-border" type="password" name="password" placeholder="请输入密码">
                </div>

                <!-- 注册按钮 - 改为button标签 -->
                <div class="fieldset">
                    <button class="full-width submit-btn" type="submit">注册</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function registered1() {
        document.getElementById("cd-login").style.display = "block";
        document.getElementById("log_registered").style.display = "none";
        $("#b").removeClass("selected");
        $("#a").addClass("selected");
    }

    function registered2() {
        document.getElementById("cd-login").style.display = "none";
        document.getElementById("log_registered").style.display = "block";
        $("#a").removeClass("selected");
        $("#b").addClass("selected");
    }
</script>
</body>
</html>