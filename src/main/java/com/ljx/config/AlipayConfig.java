package com.ljx.config;

import java.io.FileWriter;
import java.io.IOException;

/* *
 *类名：AlipayConfig
 *功能：基础配置类
 *详细：设置帐户有关信息及返回路径
 *修改日期：2026-02-20
 */
public class AlipayConfig {

    // 1. 应用ID（从沙箱应用获取）
    public static String app_id = "9021000161677543";

    // 2. 商户私钥（JAVA语言格式私钥）
    public static String merchant_private_key = "MIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC4VD/IPRdp42o2rhzGRDhY8nE0p9hMpDWQt2nZTPKcTjhC2+53cX6jyIkBbHUxm2iaIB2PwbAXIbLcG41fpeRBIcL4EPRtzRUQ+RkO8yBZGbT06XSf6U0GKem8vCsavCTq5Tl0Kfna0PO0S1J4ymFfHE8sO5HBekV+mzS4K/WmBoaxgu8mNxe1YQqx/okzAGlqdZlH1/zt9m5GnFo/e5KrPZ/3I2kgjIxckCGtocIYwhiyIMyI/BX3VJ9lt0v1ubgPyJBEcrBfIelKupgyYA3xkFVvyJV0nMjuH/Fjhx8aXjwqfG3kUbyu7bBP5UF2SBmFlZERS3XMakibyZ4mChlZAgMBAAECggEAGnduWQ/8hqWyoHtLgmRVOuBExOy8r/R8BHVxa1QTGcJZbbAqg1f2eQnYMi4ifab00/x8giGraQbbqaMDH5KwPXHdjsTQc9uYhMFfibf7ExAP3YKPzk4vUw09lG3oOoR9QIT9ROKqD3MlKuQNyW41oPRtocpD2WX3CIC8hx04vke+l0JuDqIMFu7/sNUl4t7rV1DUuPOLBeN0W3OdSeFbRyW9UiVn7vVpE7hVPX0GKTHK3q0pvOE7K8WYVbqazxkiZu2g8TkUdn7MWveAN9yN7Ikuu5vAI95Vg9tdJZ6DagV0E17SGQdz975rSlaXl4jYdqpwUyOfk2GtXHdsazrCAQKBgQD6fTKJD4d2JXXiPQ/zFvM+Ba/5onT4sUGVxFNYz9sTcDYGhkJJDImJ4k35qy0kSIHVmsbzEnb0hVOi/d0lONdwO7UIidf5V9oQPrWGmL6EIlkmHBjShWhWI++BaewEKCrDUpV7UCy/OsYDWCaIuYHhgwqK6ECYEuI2Ly39maXyeQKBgQC8Ym0Xb9yN5LboQd9U+uTKl2xV3ynHGHTMWc4EtuMCWHAbz5Z464xk+9M9/wU/ka45LQFeAUtKjVnxmK/cJkcrsldULeYi05xuvF3/R/6j1555ryMQQvvS+1okiSY0O3fPAbgdZ1Kc866VtshMus26OhJCyOap9Ar2dBhdmyil4QKBgGJ3CIB8TEGTJC3U1wo1wVRmI/C7fcOs2h0nWaQVwQZ5G6Og7zmL5hz/iqtUMKCMqAzxlLdEUOJ57pCpvl69Y2LI9bbviKiJcjzkibLpJCsI3YZvkQpgSs1hvupeWtqfd3/kXMJml9BsKB50bmFcmsOtIV3NQmcFNUsbbLa9yU/xAoGACTZzCVNiINpPi5o1Fs3SRIoVNTndrCvpAlld9uMOxP2YNfP38t/qFMIv+XcwRYSVVZx61aMQkIvLG0KRTx3cGyn0lVxNReS9YLj7i9F0hYS07lR/TXtJH29FYEYIxUMnP8tguqdj5eMQ5adzsjTsfK/8VqHGjgcuRhE1Y9aDrWECgYEAtGPB27ChOSUaxeQbZdeIzYNfRndXUUikHYDUtqjJ+HDL+43epjMORjPR5DM/nMmFk/G0kfhcbz6qlVPW/nOxut5medzovqhyWflU8n/bU5Ro8ut05Ae7LtYNFqEqg6dqW9CGTRe3jGqwnFGqPfW/yzVSdgG6gNCClXbOTJnIMNU=";

    // 3. 支付宝公钥（从沙箱应用获取）
    public static String alipay_public_key = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAqGjRGWo/Jlq07kN0tlprD8TEZFkGFHLRMItj+LUq/TuFEduUC197+eL1Vcr/jeVyFiiwipog9nbxQDRE/A8u0tLREcyWgxNfsVTck3N66OBBo7i+s9Xv3WEbwlD4Y+DDJz6hL/vHwTMadL3005bqkqDbxkzfKfFDYyZ+X1mVodVJQ2sQ/dVI4cYCSVkYZpCdZiV9jP6UsX9UeWH9aXw/6T98DyvlAcL60TQCc+EYhZ6JgOwpt4WbK9BIihzYU5g6+zCrb7LoVCLc+sHRe3qvzTDvmZkTdUB1fMbbJPeRGIBGNa9E9XtErOEo1UTxZBA6wOMK3GamO+ift9hrgplRjwIDAQAB";

    // 4. 支付宝网关（沙箱环境）
    public static String gatewayUrl = "https://openapi-sandbox.dl.alipaydev.com/gateway.do";

    // 5. 页面跳转同步通知页面路径（支付成功后的跳转地址）
    public static String return_url = "http://localhost:8090/success";

    // 6. 服务器异步通知页面路径（用于接收支付结果通知）
    public static String notify_url = "http://localhost:8090/notify";

    // 7. 签名方式（固定为RSA2）
    public static String sign_type = "RSA2";

    // 8. 字符编码格式
    public static String charset = "utf-8";

    // 9. 日志路径（用于记录支付日志）
    public static String log_path = "C:\\";

    public static void logResult(String sWord) {
        FileWriter writer = null;
        try {
            writer = new FileWriter(log_path + "alipay_log_" + System.currentTimeMillis() + ".txt");
            writer.write(sWord);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (writer != null) {
                try {
                    writer.close();
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}