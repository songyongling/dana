package com.dana.live.service;

public interface HelipayService {
    Boolean helipayRecharge(String username, String idcard, String bankName, String bankNo, String bankProvince, String bankCity, String mobile, String amount, String currency);
}
