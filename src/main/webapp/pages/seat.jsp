<!DOCTYPE html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <title>选座购票</title>
    <link rel="shortcut icon" type="image/x-icon" href="${pageContext.request.contextPath}/static/image/ico.png" media="screen" />
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link href="https://cdn.bootcss.com/font-awesome/5.8.0/css/all.css" rel="stylesheet" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/public.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/public/bootstrap-4.4.1/dist/css/bootstrap.css">
    <script src="${pageContext.request.contextPath}/static/js/jquery-1.11.0.min.js"></script>
    <script src="${pageContext.request.contextPath}/static/public/bootstrap-4.4.1/dist/js/bootstrap.js"></script>
    <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet" type="text/css" media="all" />
    <link href="${pageContext.request.contextPath}/static/css/seat.css" rel="stylesheet">
    <script src="${pageContext.request.contextPath}/static/js/jquery.seat-charts.js"></script>
</head>
<body>

<jsp:include page="header.jsp"/>
<div class="content">
    <div class="main">
        <h2>选座购票</h2>
        <div class="demo">
            <div id="seat-map">
                <div class="front">屏幕</div>
            </div>
            <div class="booking-details">
                <ul class="book-left">
                    <li>电影名字:</li>
                    <li>放映时间:</li>
                    <li>数量:</li>
                    <li>总价:</li>
                    <li>座位:</li>
                </ul>
                <ul class="book-right">
                    <li>${msm.movieName}</li>
                    <li>${msm.scheduleDate} ${fn:substring(msm.scheduleTime, 0, 5)}</li>
                    <li><span id="counter">0</span></li>
                    <li><b><i>￥</i><span id="total">0</span></b></li>
                    <li class="seat-placeholder">&nbsp;</li>
                </ul>
                <div class="clear"></div>
                <ul id="selected-seats" class="scrollbar scrollbar1"></ul>

                <form action="${pageContext.request.contextPath}/userorder/buy">
                    <input type="hidden" id="scheduleId" name="scheduleId">
                    <input type="hidden" id="form-input" name="rc">
                    <input type="hidden" id="price" name="price">
                    <button class="checkout-button" id="sub-btn" type="submit">购买</button>
                </form>
                <div id="legend"></div>
            </div>
            <div style="clear:both"></div>
        </div>
    </div>
</div>

<script type="text/javascript">
    var price = 10;
    $(document).ready(function() {
        var $cart = $('#selected-seats'),
            $counter = $('#counter'),
            $total = $('#total'),
            $unavaarr = [],
            $unavaarr2 = [],
            $scheduleId = 0;

        // 获取已售座位和价格
        function loadXMLDoc() {
            var xmlhttp;
            if (window.XMLHttpRequest) {
                xmlhttp = new XMLHttpRequest();
            } else {
                xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
            }
            xmlhttp.onreadystatechange = function() {
                if (xmlhttp.readyState == 4 && xmlhttp.status == 200) {
                    var resText = JSON.parse(this.responseText);
                    if (resText.rc) {
                        $unavaarr.push(resText.rc);
                        for (var i = 0; i < $unavaarr.length; i++) {
                            if (sc) {
                                sc.get($unavaarr[i]).status('unavailable');
                            }
                        }
                    }
                    $scheduleId = resText.scheduleId;
                    price = resText.price;
                }
            };
            var urlParams = new URLSearchParams(window.location.search);
            var movieId = urlParams.get('id');
            xmlhttp.open("GET", "${pageContext.request.contextPath}/userorder/addajax?id=" + movieId, true);
            xmlhttp.send();
        }


        var sc = $('#seat-map').seatCharts({
            map: [
                'uuuuuuuuuu',
                'aaaaaaaaaa',
                'aaaaaaaaaa',
                'aaaaaaaaaa',
                'aaaaaaaaaa',
                'aaaaaaaaaa',
                'aaaaaaaaaa'
            ],
            // 定义所有座位字符的类型
            seats: {
                u: {
                    status: 'unavailable',
                    classes: 'unavailable-seat',
                    tooltip: '此座位不可选'
                },
                a: {
                    status: 'available',
                    classes: 'available-seat'
                }
            },
            naming: {
                top: false,
                getLabel: function(character, row, column) {
                    return column;
                }
            },
            legend: {
                node: $('#legend'),
                items: [
                    ['a', 'available', '可购买'],
                    ['a', 'unavailable', '已购买'],
                    ['a', 'selected', '已选择']
                ]
            },
            click: function() {
                if (this.status() == 'available') {
                    $('<li>' + (this.settings.row + 1) + '排' + this.settings.label + '座</li>')
                        .attr('id', 'cart-item-' + this.settings.id)
                        .data('seatId', this.settings.id)
                        .appendTo($cart);

                    $counter.text(sc.find('selected').length + 1);
                    $total.text(recalculateTotal(sc) + price);

                    return 'selected';
                } else if (this.status() == 'selected') {
                    $counter.text(sc.find('selected').length - 1);
                    $total.text(recalculateTotal(sc) - price);
                    $('#cart-item-' + this.settings.id).remove();
                    return 'available';
                } else if (this.status() == 'unavailable') {
                    return 'unavailable';
                } else {
                    return this.style();
                }
            }
        });

        // 提交购买
        $("#sub-btn").click(function() {
            $unavaarr2.push(sc.find('selected').seatIds);
            sc.get(sc.find('selected').seatIds).status('unavailable');

            $("#scheduleId").val($scheduleId);
            $("#form-input").val($unavaarr2);
            $("#price").val(price);
        });

        // 计算总价
        function recalculateTotal(sc) {
            var total = 0;
            sc.find('selected').each(function() {
                total += price;
            });
            return total;
        }

        // 加载已售座位
        loadXMLDoc();

        // 确保计数器初始为0
        $('#counter').text(0);
    });
</script>
</body>
</html>