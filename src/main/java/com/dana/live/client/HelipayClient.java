package com.dana.live.client;

import com.dana.live.dto.HelipayResult;

import java.util.Map;

/**
 * 合利宝支付客户端
 */
public interface HelipayClient {

    /**
     * 创建支付订单
     * @param params 请求参数
     * @return 支付结果
     */
    HelipayResult createPayment(Map<String, String> params);

    /**
     * 查询订单状态
     * @param orderId 订单ID
     * @return 订单状态结果
     */
    HelipayResult queryOrder(String orderId);

    /**
     * 验证签名
     * @param params 回调参数
     * @return 签名是否有效
     */
    boolean verifySign(Map<String, String> params);

    /**
     * 生成签名
     * @param params 待签名参数
     * @return 签名结果
     */
    String generateSign(Map<String, String> params);
}