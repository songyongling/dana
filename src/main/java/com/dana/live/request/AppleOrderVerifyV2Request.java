package com.dana.live.request;

import lombok.Data;

@Data
public class AppleOrderVerifyV2Request {
    private String goodsId;
    private String purchaseToken;
    private String goodsType;
    private String purchaseId;
}
