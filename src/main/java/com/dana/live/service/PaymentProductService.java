package com.dana.live.service;

import com.dana.live.vo.PaymentProductVO;

import java.util.List;

public interface PaymentProductService {
    List<PaymentProductVO> getProductsByPlatform(String google);
}
