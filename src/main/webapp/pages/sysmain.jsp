<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>用户管理</title>
    <link rel="shortcut icon" type="image/x-icon" href="${pageContext.request.contextPath}/static/image/ico.png" media="screen" />
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0, minimum-scale=1.0, maximum-scale=1.0, user-scalable=0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/layuiadmin/layui/css/layui.css" media="all">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/layuiadmin/style/admin.css" media="all">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/public.css">
    <style>
        .white { padding: 10px; }
        .white .white-insert { padding: 15px; background-color: white; overflow: hidden; }
        .btn { float: right; }
        table { text-align: center; }
    </style>
</head>
<body>
<jsp:include page="sysheader.jsp"/>
<div class="layui-body">
    <div style="padding: 60px;">
        <div class="white">
            <div class="white-insert">
                <a href="${pageContext.request.contextPath}/pages/sysUser_add.jsp" class="layui-btn layui-btn-normal">添加</a>
                <table class="layui-table">
                    <thead>
                    <tr>
                        <th>用户名字</th><th>密码</th><th>头像</th><th>用户类型</th><th>注册时间</th><th>操作</th>
                    </tr>
                    </thead>
                    <tbody id="userTableBody">
                    <tr><td colspan="6" style="text-align: center;">加载中...</td></tr>
                    </tbody>
                </table>
                <div id="pagination" class="btn"></div>
            </div>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/static/layuiadmin/layui/layui.js"></script>
<script src="${pageContext.request.contextPath}/static/public/jquery-3.5.1.js"></script>

<script>
    // 原有的表格数据渲染代码（保持不变）
    $(document).ready(function() {
        var jsonData = {
            "code": 0, "msg": "", "count": 6,
            "data": [
                {"userName":"123","password":"...","userphoto":"/static/image/user2.jpg","usertype":"ROLE_ADMIN","usertypeStr":"管理员","regtime":"2025-04-13"},

            ]
        };
        function renderUserTable(data) {
            var html = '';
            for (var i = 0; i < data.data.length; i++) {
                var user = data.data[i];
                html += '<tr>';
                html += '<td>' + user.userName + '</td>';
                html += '<td>******</td>';
                html += '<td><img style="width: 40px;height: 40px;border-radius: 50%" src="${pageContext.request.contextPath}' + user.userphoto + '"></td>';
                html += '<td>' + user.usertypeStr + '</td>';
                html += '<td>' + user.regtime + '</td>';
                html += '<td><a onclick="return confirm(\'是否确认删除\')" href="${pageContext.request.contextPath}/sysUser/delete?name=' + user.userName + '" class="layui-btn layui-btn-danger layui-btn-sm">删除</a></td>';
                html += '</tr>';
            }
            $('#userTableBody').html(html);

        }
        renderUserTable(jsonData);
    });

    layui.config({ base: '${pageContext.request.contextPath}/static/layuiadmin/' }).extend({ index: 'lib/index' }).use('index');
</script>


</body>
</html>