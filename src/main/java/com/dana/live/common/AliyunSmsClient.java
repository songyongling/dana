package com.dana.live.common;

import com.aliyun.dysmsapi20170525.Client;
import com.aliyun.dysmsapi20170525.models.SendSmsRequest;
import com.aliyun.dysmsapi20170525.models.SendSmsResponse;
import com.aliyun.dysmsapi20170525.models.SendSmsResponseBody;
import com.aliyun.tea.TeaException;
import com.aliyun.teaopenapi.models.Config;
import com.aliyun.teautil.models.RuntimeOptions;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

/**
 * 阿里云短信API调用工具类
 */
@Component
public class AliyunSmsClient {
    private static final Logger logger = LoggerFactory.getLogger(AliyunSmsClient.class);

    // 从配置文件注入阿里云认证信息
    @Value("${sms.aliyun.access-key-id}")
    private String accessKeyId;

    @Value("${sms.aliyun.access-key-secret}")
    private String accessKeySecret;

    // 短信签名（需在阿里云控制台申请）
    @Value("${sms.aliyun.sign-name}")
    private String signName;

    // 短信模板ID（需在阿里云控制台申请，模板需包含{code}变量）
    @Value("${sms.aliyun.template-code}")
    private String templateCode;

    /**
     * 发送短信验证码
     * @param phone 接收短信的手机号（支持国内手机号，格式：13800138000）
     * @param code 验证码内容（如：6位数字）
     * @throws Exception 发送失败时抛出异常
     */
    public void sendVerificationCode(String phone, String code) throws Exception {
        // 1. 初始化阿里云客户端配置
        Config config = new Config()
                // 阿里云AccessKey ID（必填）
                .setAccessKeyId(accessKeyId)
                // 阿里云AccessKey Secret（必填）
                .setAccessKeySecret(accessKeySecret);
        // 短信API endpoint（固定值，无需修改）
        config.endpoint = "dysmsapi.aliyuncs.com";

        // 2. 创建客户端实例
        Client client = new Client(config);

        // 3. 构建发送短信请求
        SendSmsRequest request = new SendSmsRequest()
                // 接收短信的手机号（多个手机号用逗号分隔，如：13800138000,13900139000）
                .setPhoneNumbers(phone)
                // 短信签名（需与阿里云控制台申请的签名一致）
                .setSignName(signName)
                // 短信模板ID（需与阿里云控制台申请的模板一致）
                .setTemplateCode(templateCode)
                // 模板参数（JSON格式，需与模板中的变量对应，如：{"code":"123456"}）
                .setTemplateParam("{\"code\":\"" + code + "\"}");

        // 4. 发送请求并处理响应
        RuntimeOptions runtime = new RuntimeOptions();
        try {
            // 调用阿里云API发送短信
            SendSmsResponse response = client.sendSmsWithOptions(request, runtime);
            SendSmsResponseBody body = response.getBody();

            // 5. 解析响应结果（阿里云返回码："OK"表示成功）
            if (!"OK".equals(body.getCode())) {
                // 发送失败，抛出异常（包含错误信息）
                throw new RuntimeException("阿里云短信发送失败：" + body.getMessage() + "（错误码：" + body.getCode() + "）");
            }

            logger.info("短信发送成功，手机号：{}，验证码：{}，请求ID：{}",
                    phone, code, body.getRequestId());

        } catch (TeaException e) {
            // 阿里云SDK抛出的异常（如参数错误、认证失败等）
            logger.error("阿里云短信SDK异常：{}，错误码：{}", e.getMessage(), e.getCode());
            throw new RuntimeException("短信发送失败，请检查配置", e);
        } catch (Exception e) {
            // 其他异常（如网络错误）
            logger.error("短信发送异常：{}", e.getMessage());
            throw new RuntimeException("短信发送失败，请稍后重试", e);
        }
    }
}
