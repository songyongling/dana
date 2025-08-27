package com.dana.live.service;

public interface ApplePaymentService {

    boolean verifyAppleOrderV2(String goodsId, String purchaseToken, String goodsType, String purchaseId);

    boolean verifyAppleOrder(String goodsId, String orderId, String purchaseToken, String purchaseId);
}
