package com.dana.live.request;

import lombok.Data;

@Data
public class AppleOrderVerifyRequest {
    private String goodsId;
    private String orderId;
    private String purchaseToken;
    private String purchaseId;
}
