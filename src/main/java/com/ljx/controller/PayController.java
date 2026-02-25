package com.ljx.controller;

import com.alipay.api.AlipayApiException;
import com.alipay.api.AlipayClient;
import com.alipay.api.DefaultAlipayClient;
import com.alipay.api.request.AlipayTradePagePayRequest;
import com.ljx.config.AlipayConfig;
import com.ljx.entity.TMovieorder;
import com.ljx.service.TMovieorderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

@Controller
public class PayController {
    @Autowired
    private TMovieorderService tMovieorderService;

    /**
     * 支付成功后的同步跳转处理
     */
    @RequestMapping("/success")
    public String success(HttpServletRequest request) {
        try {
            // 1. 获取支付宝返回的所有参数
            Map<String, String> params = new HashMap<>();
            Map<String, String[]> requestParams = request.getParameterMap();

            // 遍历所有参数，存入Map中
            for (Iterator<String> iter = requestParams.keySet().iterator(); iter.hasNext();) {
                String name = iter.next();
                String[] values = requestParams.get(name);
                String valueStr = "";
                for (int i = 0; i < values.length; i++) {
                    valueStr = (i == values.length - 1) ? valueStr + values[i] : valueStr + values[i] + ",";
                }
                params.put(name, valueStr);
            }

            // 2. 获取订单号（out_trade_no）
            String out_trade_no = params.get("out_trade_no");
            System.out.println("=============== 支付成功回调 ===============");
            System.out.println("订单号：" + out_trade_no);
            System.out.println("支付宝交易号：" + params.get("trade_no"));
            System.out.println("支付金额：" + params.get("total_amount"));
            System.out.println("==========================================");

            // 3. 修改订单状态为"待出票"(1)
            if (out_trade_no != null && !out_trade_no.isEmpty()) {
                TMovieorder t = new TMovieorder();
                t.setOrderid(Integer.parseInt(out_trade_no));
                t.setStatus(1);  // 1表示待出票
                tMovieorderService.update(t);
                System.out.println("订单状态已更新为：待出票");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 4. 跳转到订单列表页面
        return "redirect:/userorder/findorder?page=1&pagesize=2";
    }

    /**
     * 发起支付请求
     */
    @RequestMapping("/pay")
    public void payController(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");

        // 获得初始化的AlipayClient
        AlipayClient alipayClient = new DefaultAlipayClient(
                AlipayConfig.gatewayUrl,
                AlipayConfig.app_id,
                AlipayConfig.merchant_private_key,
                "json",
                AlipayConfig.charset,
                AlipayConfig.alipay_public_key,
                AlipayConfig.sign_type
        );

        // 设置请求参数
        AlipayTradePagePayRequest alipayRequest = new AlipayTradePagePayRequest();
        alipayRequest.setReturnUrl(AlipayConfig.return_url);
        alipayRequest.setNotifyUrl(AlipayConfig.notify_url);

        // 商户订单号（请求参数中获取）
        String out_trade_no = new String(request.getParameter("WIDout_trade_no").getBytes("ISO-8859-1"), "UTF-8");
        // 付款金额
        String total_amount = new String(request.getParameter("WIDtotal_amount").getBytes("ISO-8859-1"), "UTF-8");
        // 订单名称（电影名称）
        String subject = new String(request.getParameter("WIDsubject").getBytes("ISO-8859-1"), "UTF-8");
        // 商品描述
        String body = new String(request.getParameter("WIDbody").getBytes("ISO-8859-1"), "UTF-8");

        // 设置业务参数
        alipayRequest.setBizContent("{\"out_trade_no\":\"" + out_trade_no + "\","
                + "\"total_amount\":\"" + total_amount + "\","
                + "\"subject\":\"" + subject + "\","
                + "\"body\":\"" + body + "\","
                + "\"product_code\":\"FAST_INSTANT_TRADE_PAY\"}");

        // 请求支付宝，生成支付表单
        String form = "";
        try {
            form = alipayClient.pageExecute(alipayRequest).getBody(); // 调用SDK生成表单
            System.out.println("生成支付表单成功，订单号：" + out_trade_no);
        } catch (AlipayApiException e) {
            e.printStackTrace();
            response.getWriter().write("支付宝支付调用失败：" + e.getMessage());
            return;
        }

        // 将支付表单输出到页面（自动跳转到支付宝）
        response.setContentType("text/html;charset=" + AlipayConfig.charset);
        response.getWriter().write(form);
        response.getWriter().flush();
        response.getWriter().close();
    }
}