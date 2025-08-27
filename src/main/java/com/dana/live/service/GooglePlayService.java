package com.dana.live.service;

public interface GooglePlayService {
    boolean verifyPurchase(String productId, String purchaseToken, String purchaseId);
}
