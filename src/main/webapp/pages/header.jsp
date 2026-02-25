<!DOCTYPE html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib uri="http://www.springframework.org/security/tags" prefix="security"%>
<header>
    <div class="input" id="navbar">
        <div class="logo">
            <a href="${pageContext.request.contextPath}/movies/home">
                <img src="${pageContext.request.contextPath}/static/image/09.png" alt="logo">
            </a>
        </div>

        <div class="input-container">
            <div class="search-wrapper">
                <form action="${pageContext.request.contextPath}/movies/findByname" id="searchForm">
                    <div class="search-box" id="searchBox">
                        <input type="text" class="search-input" name="name" placeholder="搜索电影..." id="searchInput" />
                        <button type="button" class="search-icon" id="searchIcon">
                            <i class="fas fa-search"></i>
                        </button>
                    </div>
                    <input type="hidden" name="page" value="1">
                    <input type="hidden" name="pagesize" value="12">
                </form>
            </div>
        </div>

        <security:authorize access="hasAnyAuthority('ROLE_ADMIN')">
            <a class="btn-default" href="${pageContext.request.contextPath}/pages/sysmain.jsp" role="button">管理员</a>
        </security:authorize>

        <div class="login">
            <a href="${pageContext.request.contextPath}/user/find">我</a>
            <div class="usrmess">
                <a href="${pageContext.request.contextPath}/user/find">我的</a>
                <a href="${pageContext.request.contextPath}/logout">退出</a>
            </div>
        </div>
    </div>
</header>

<script>
    $(document).ready(function() {
        var $searchBox = $('#searchBox');
        var $searchInput = $('#searchInput');
        var $searchIcon = $('#searchIcon');

        $searchBox.hover(
            function() { $(this).addClass('expanded'); },
            function() { if ($searchInput.val().trim() === '') $(this).removeClass('expanded'); }
        );

        $searchInput.focus(function() { $searchBox.addClass('expanded'); });
        $searchInput.blur(function() {
            if ($(this).val().trim() === '') $searchBox.removeClass('expanded');
        });

        $searchIcon.click(function() {
            if ($searchInput.val().trim() !== '') $('#searchForm').submit();
        });

        // 用户菜单
        var timer;
        $(".login").mouseenter(function() {
            clearTimeout(timer);
            $(this).children(".usrmess").stop(true, true).slideDown(200);
        });
        $(".login").mouseleave(function() {
            var $this = $(this);
            timer = setTimeout(function() {
                if (!$this.children(".usrmess").is(":hover")) {
                    $this.children(".usrmess").stop(true, true).slideUp(150);
                }
            }, 300);
        });
        $(".usrmess").mouseenter(function() {
            clearTimeout(timer);
            $(this).stop(true, true).show();
        });
        $(".usrmess").mouseleave(function() {
            $(this).stop(true, true).slideUp(150);
        });
    });
</script>