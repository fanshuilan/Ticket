<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>添加电影</title>
    <link rel="shortcut icon" type="image/x-icon" href="${pageContext.request.contextPath}/static/image/ico.png"
          media="screen"/>
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0, minimum-scale=1.0, maximum-scale=1.0, user-scalable=0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/layuiadmin/layui/css/layui.css" media="all">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/layuiadmin/style/admin.css" media="all">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/static/public/bootstrap-4.4.1/dist/css/bootstrap.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/public.css">
    <script src="${pageContext.request.contextPath}/static/public/jquery-3.5.1.js"></script>
    <script src="${pageContext.request.contextPath}/static/public/bootstrap-4.4.1/dist/js/bootstrap.js"></script>
    <style>
        .white {
            padding: 10px;
        }
        .white .white-insert {
            padding: 15px;
            background-color: white;
            overflow: hidden;
        }
        .btn {
            float: right;
        }
        .layui-form-item {
            margin-bottom: 8px;
        }
        .layui-form-label {
            width: 110px;
        }
        .files-photo {
            line-height: 32px;
            border: none;
        }
    </style>
</head>
<body>
<jsp:include page="sysheader.jsp"/>

<div class="layui-body">
    <!-- 内容主体区域 -->
    <div style="padding: 60px;">
        <div class="white">
            <div class="white-insert">
                <form action="${pageContext.request.contextPath}/sysMovies/add" class="layui-form" method="post"
                      enctype="multipart/form-data">
                    <div class="layui-form-item">
                        <label class="layui-form-label">电影名字：</label>
                        <div class="layui-input-block">
                            <input type="text" name="moviename" id="MovieName"
                                   placeholder="请输入" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">电影图片：</label>
                        <div class="layui-input-block">
                            <input type="file" name="photo" id="photoFile" style="display: none;" accept="image/*" onchange="updateFileName()">
                            <div style="display: flex; gap: 10px; align-items: center;">
                                <button type="button" class="layui-btn layui-btn-primary" onclick="document.getElementById('photoFile').click();">选择图片</button>
                                <span id="file-name-display" style="color: #616161; font-size: 14px;">未选择文件</span>
                            </div>
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">导演：</label>
                        <div class="layui-input-block">
                            <input id="daoyan" type="text" name="director"
                                   placeholder="请输入" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">演员：</label>
                        <div class="layui-input-block">
                            <input id="yanyuan" type="text" name="mainperformer"
                                   placeholder="请输入" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">时长：</label>
                        <div class="layui-input-block">
                            <input id="shichang" type="text" name="duration"
                                   placeholder="请输入" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">区域：</label>
                        <div class="layui-input-block">
                            <input id="quyu" type="text" name="area"
                                   placeholder="请输入" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label id="shangyingriqi" class="layui-form-label">上映日期：</label>
                        <div class="layui-input-block">
                            <input id="test2" type="text" name="releasedate"
                                   placeholder="请输入" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">票价：</label>
                        <div class="layui-input-block">
                            <input id="piaojia" type="text" name="price"
                                   placeholder="请输入" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">简介：</label>
                        <div class="layui-input-block">
                            <textarea id="jianjie" name="opera" placeholder="请输入"
                                      class="layui-textarea"></textarea>
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">类型：</label>
                        <div class="layui-input-block">
                            <c:forEach items="${sorts}" var="sort">
                                <input type="checkbox" name="sortid" title="${sort.sorts}" value="${sort.id}">
                            </c:forEach>
                        </div>
                    </div>

                    <!-- 按钮区域 -->
                    <div>
                        <button id="tijiao" type="button" class="btn btn-primary" onclick="PanKong()">提交</button>
                        <button type="button"
                                onclick="window.location.href='${pageContext.request.contextPath}/sysMovies/findAll?page=1&pageSize=10'"
                                data-dismiss="modal" class="btn btn-secondary">取消
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/static/layuiadmin/layui/layui.js"></script>
<script>
    layui.config({
        base: '${pageContext.request.contextPath}/static/layuiadmin/'
    }).extend({
        index: 'lib/index'
    }).use('index');
</script>

<script>
    function updateFileName() {
        var fileInput = document.getElementById('photoFile');
        var displaySpan = document.getElementById('file-name-display');
        if (fileInput.files.length > 0) {
            displaySpan.textContent = fileInput.files[0].name;
        } else {
            displaySpan.textContent = '未选择文件';
        }
    }

    function PanKong() {
        var MovieName = document.getElementById("MovieName").value.trim();
        var daoyan = document.getElementById("daoyan").value.trim();
        var yanyuan = document.getElementById("yanyuan").value.trim();
        var shichang = document.getElementById("shichang").value.trim();
        var quyu = document.getElementById("quyu").value.trim();
        var test2 = document.getElementById("test2").value.trim();
        var piaojia = document.getElementById("piaojia").value.trim();
        var jianjie = document.getElementById("jianjie").value.trim();
        var fileInput = document.getElementById("photoFile");
        var checkboxes = document.getElementsByName("sortid");
        var tijiao = document.getElementById("tijiao");

        if (MovieName.length === 0) {
            alert("请填写电影名称");
            return;
        }
        if (!fileInput.files || fileInput.files.length === 0) {
            alert("请上传电影图片");
            return;
        }
        if (daoyan.length === 0) {
            alert("请填写导演姓名");
            return;
        }
        if (yanyuan.length === 0) {
            alert("请填写演员信息");
            return;
        }
        if (shichang.length === 0) {
            alert("时长不能为空");
            return;
        }
        if (quyu.length === 0) {
            alert("区域未填写");
            return;
        }
        if (test2.length === 0) {
            alert("请填写上映日期");
            return;
        }
        if (piaojia.length === 0) {
            alert("请填写票价");
            return;
        }
        if (jianjie.length === 0) {
            alert("请填写电影简介");
            return;
        }

        // 数字校验
        if (isNaN(shichang) || Number(shichang) <= 0) {
            alert("时长应为正数");
            return;
        }
        if (isNaN(piaojia) || Number(piaojia) <= 0) {
            alert("票价应为正数");
            return;
        }

        var checked = false;
        for (var i = 0; i < checkboxes.length; i++) {
            if (checkboxes[i].checked) {
                checked = true;
                break;
            }
        }
        if (!checked) {
            alert("请至少勾选一个电影类型");
            return;
        }

        // 所有验证通过，提交表单
        tijiao.type = "submit";
    }

    var _hmt = _hmt || [];
    (function () {
        var hm = document.createElement("script");
        hm.src = "https://hm.baidu.com/hm.js?d214947968792b839fd669a4decaaffc";
        var s = document.getElementsByTagName("script")[0];
        s.parentNode.insertBefore(hm, s);
    })();
</script>

<script>
    layui.use(['form', 'laydate'], function () {
        var form = layui.form,
            laydate = layui.laydate;

        laydate.render({
            elem: '#test2',
            type: 'datetime'
        });
    });
</script>

</body>
</html>