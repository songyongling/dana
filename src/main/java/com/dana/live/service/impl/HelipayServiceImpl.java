package com.dana.live.service.impl;

import com.dana.live.client.HelipayClient;
import com.dana.live.mapper.RechargeOrderMapper;
import com.dana.live.service.HelipayService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class HelipayServiceImpl implements HelipayService {
    @Autowired
    private RechargeOrderMapper orderMapper;
    @Autowired
    private HelipayClient helipayClient; // 合利宝客户端

    @Override
    public Boolean helipayRecharge(String username, String idcard, String bankName, String bankNo, String bankProvince, String bankCity, String mobile, String amount, String currency) {
        return false;
    }
}
