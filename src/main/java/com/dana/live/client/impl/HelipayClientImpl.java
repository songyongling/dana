package com.dana.live.client.impl;

import cn.hutool.json.JSONUtil;
import com.dana.live.client.HelipayClient;
import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.common.util.MD5Util;
import com.dana.live.dto.HelipayResult;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Component;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.client.RestTemplate;

import java.util.*;

/**
 * 合利宝支付客户端实现
 */
@Slf4j
@Component
public class HelipayClientImpl implements HelipayClient {

    @Value("${helipay.api.url}")
    private String apiUrl;

    @Value("${helipay.merchant.id}")
    private String merchantId;

    @Value("${helipay.merchant.key}")
    private String merchantKey;

    @Value("${helipay.notify.url}")
    private String notifyUrl;

    private final RestTemplate restTemplate = new RestTemplate();

    @Override
    public HelipayResult createPayment(Map<String, String> params) {
        try {
            // 添加必要参数
            params.put("merchant_id", merchantId);
            params.put("notify_url", notifyUrl);
            params.put("timestamp", String.valueOf(System.currentTimeMillis()));

            // 生成签名
            String sign = generateSign(params);
            params.put("sign", sign);

            // 发送请求
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_FORM_URLENCODED);

            MultiValueMap<String, String> formData = new LinkedMultiValueMap<>();
            params.forEach(formData::add);

            HttpEntity<MultiValueMap<String, String>> entity = new HttpEntity<>(formData, headers);
            ResponseEntity<String> response = restTemplate.postForEntity(apiUrl + "/payment/create", entity, String.class);

            if (response.getStatusCode() != HttpStatus.OK) {
                log.error("合利宝支付创建失败，HTTP状态码: {}", response.getStatusCode());
                return HelipayResult.fail("支付创建失败，状态码异常");
            }

            // 解析响应
            return parseResponse(response.getBody());
        } catch (Exception e) {
            log.error("合利宝支付创建异常", e);
            throw new BusinessException(ErrorCode.SYSTEM_ERROR, "支付系统暂时不可用");
        }
    }

    @Override
    public HelipayResult queryOrder(String orderId) {
        try {
            Map<String, String> params = new HashMap<>();
            params.put("merchant_id", merchantId);
            params.put("order_no", orderId);
            params.put("timestamp", String.valueOf(System.currentTimeMillis()));

            String sign = generateSign(params);
            params.put("sign", sign);

            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_FORM_URLENCODED);

            MultiValueMap<String, String> formData = new LinkedMultiValueMap<>();
            params.forEach(formData::add);

            HttpEntity<MultiValueMap<String, String>> entity = new HttpEntity<>(formData, headers);
            ResponseEntity<String> response = restTemplate.postForEntity(apiUrl + "/order/query", entity, String.class);

            if (response.getStatusCode() != HttpStatus.OK) {
                log.error("合利宝订单查询失败，HTTP状态码: {}", response.getStatusCode());
                return HelipayResult.fail("订单查询失败，状态码异常");
            }

            return parseResponse(response.getBody());
        } catch (Exception e) {
            log.error("合利宝订单查询异常", e);
            throw new BusinessException(ErrorCode.SYSTEM_ERROR, "支付系统暂时不可用");
        }
    }

    @Override
    public boolean verifySign(Map<String, String> params) {
        try {
            // 移除签名参数
            String sign = params.remove("sign");

            // 生成签名
            String generatedSign = generateSign(params);

            // 比较签名
            return sign != null && sign.equals(generatedSign);
        } catch (Exception e) {
            log.error("合利宝签名验证异常", e);
            return false;
        }
    }

    @Override
    public String generateSign(Map<String, String> params) {
        try {
            // 1. 过滤空值参数
            Map<String, String> filteredParams = new TreeMap<>();
            for (Map.Entry<String, String> entry : params.entrySet()) {
                if (entry.getValue() != null && !entry.getValue().trim().isEmpty()) {
                    filteredParams.put(entry.getKey(), entry.getValue().trim());
                }
            }

            // 2. 按照key升序排序
            List<String> keys = new ArrayList<>(filteredParams.keySet());
            Collections.sort(keys);

            // 3. 拼接参数
            StringBuilder paramStr = new StringBuilder();
            for (String key : keys) {
                paramStr.append(key).append("=").append(filteredParams.get(key)).append("&");
            }

            // 4. 拼接商户密钥
            paramStr.append("key=").append(merchantKey);

            // 5. MD5加密
            return MD5Util.md5(paramStr.toString()).toUpperCase();
        } catch (Exception e) {
            log.error("合利宝签名生成异常", e);
            throw new BusinessException(ErrorCode.SYSTEM_ERROR, "签名生成失败");
        }
    }

    // 解析响应结果
    private HelipayResult parseResponse(String responseBody) {
        // 实际业务中需要根据合利宝返回的具体格式解析
        // 这里简化处理，假设返回JSON格式
        try {
            @SuppressWarnings("unchecked")
            Map<String, Object> resultMap = JSONUtil.toBean(responseBody, Map.class);

            HelipayResult result = new HelipayResult();
            result.setSuccess("0000".equals(resultMap.get("code")));
            result.setErrorCode(resultMap.get("code").toString());
            result.setErrorMessage(resultMap.get("message").toString());

            if (result.isSuccess()) {
                @SuppressWarnings("unchecked")
                Map<String, Object> data = (Map<String, Object>) resultMap.get("data");
                result.setPayUrl(data.get("payUrl").toString());
                result.setFormData(data.get("formData").toString());
                result.setTransactionId(data.get("transactionId").toString());
            }

            return result;
        } catch (Exception e) {
            log.error("解析合利宝响应失败: {}", responseBody, e);
            return HelipayResult.fail("支付系统响应格式异常");
        }
    }
}