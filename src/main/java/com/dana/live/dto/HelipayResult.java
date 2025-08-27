package com.dana.live.dto;

import lombok.Data;

/**
 * 合利宝支付结果
 */
@Data
public class HelipayResult {
    /**
     * 是否成功
     */
    private boolean success;

    /**
     * 错误码
     */
    private String errorCode;

    /**
     * 错误信息
     */
    private String errorMessage;

    /**
     * 支付链接
     */
    private String payUrl;

    /**
     * 表单数据
     */
    private String formData;

    /**
     * 交易ID
     */
    private String transactionId;

    /**
     * 创建失败结果
     */
    public static HelipayResult fail(String message) {
        HelipayResult result = new HelipayResult();
        result.setSuccess(false);
        result.setErrorMessage(message);
        return result;
    }
}