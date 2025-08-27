package com.dana.live.service.impl;

import com.dana.live.service.ApplePaymentService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import org.springframework.web.client.RestTemplate;
import org.springframework.http.ResponseEntity;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import java.util.HashMap;
import java.util.Map;

@Service
@Slf4j
public class ApplePaymentServiceImpl implements ApplePaymentService {
    //测试
    private static final String APPLE_SANDBOX_VERIFY_URL = "https://sandbox.itunes.apple.com/verifyReceipt";
    //生产
    private static final String APPLE_PRODUCTION_VERIFY_URL = "https://buy.itunes.apple.com/verifyReceipt";

    private final RestTemplate restTemplate = new RestTemplate();

    @Override
    public boolean verifyAppleOrderV2(String goodsId, String purchaseToken, String goodsType, String purchaseId) {
        return verifyReceipt(purchaseToken);
    }

    @Override
    public boolean verifyAppleOrder(String goodsId, String orderId, String purchaseToken, String purchaseId) {
        return verifyReceipt(purchaseToken);
    }

    /**
     * 调用苹果官方接口校验凭证，自动切换沙箱/生产
     */
    private boolean verifyReceipt(String receiptData) {
        if (!StringUtils.hasText(receiptData)) return false;
        Map<String, Object> params = new HashMap<>();
        params.put("receipt-data", receiptData);
        params.put("password", ""); // 可选：App专用共享密钥
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        HttpEntity<Map<String, Object>> entity = new HttpEntity<>(params, headers);
        // 先请求生产环境
        ResponseEntity<Map> response = restTemplate.postForEntity(APPLE_PRODUCTION_VERIFY_URL, entity, Map.class);
        Map body = response.getBody();
        if (body == null) return false;
        Object status = body.get("status");
        // 21007表示沙箱凭证发到生产环境，需要切换到沙箱
        if (status != null && "21007".equals(status.toString())) {
            response = restTemplate.postForEntity(APPLE_SANDBOX_VERIFY_URL, entity, Map.class);
            body = response.getBody();
            if (body == null) return false;
            status = body.get("status");
        }
        // status==0表示校验成功
        return status != null && "0".equals(status.toString());
    }
}
