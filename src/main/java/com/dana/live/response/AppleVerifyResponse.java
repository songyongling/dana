package com.dana.live.response;

import lombok.Data;

import java.util.List;

@Data
public class AppleVerifyResponse {
    /**
     * 状态码：0表示验证成功
     */
    private Integer status;

    /**
     * 原始凭证数据
     */
    private String receipt;

    /**
     * 最新的订阅凭证信息
     */
    private List<AppleInAppPurchase> latestReceiptInfo;

    /**
     * 环境：Sandbox或Production
     */
    private String environment;

    // 其他可能的字段...


}

