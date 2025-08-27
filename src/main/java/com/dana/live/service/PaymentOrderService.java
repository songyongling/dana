package com.dana.live.service;

public interface PaymentOrderService {
    String createOrder(String goodsId, Integer goodsType, String platform);

    Boolean verifyOrder(String orderId, String goodsId, String purchaseToken, String purchaseId);
}
