package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.PaymentProduct;
import com.dana.live.mapper.PaymentProductMapper;
import com.dana.live.service.PaymentProductService;
import com.dana.live.vo.PaymentProductVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class PaymentProductServiceImpl implements PaymentProductService {
    @Autowired
    private PaymentProductMapper productMapper;

    @Override
    public List<PaymentProductVO> getProductsByPlatform(String platform) {
        List<PaymentProduct> products = productMapper.selectList(
                new QueryWrapper<PaymentProduct>()
                        .eq("platform", platform)
                        .eq("status", 1) // 只返回启用的商品
                        .orderByAsc("price")
        );

        return products.stream().map(product -> {
            PaymentProductVO vo = new PaymentProductVO();
            vo.setId(product.getProductId());
            vo.setDescription(product.getDescription());
            vo.setCurrency(product.getCurrency());
            vo.setPrice(product.getPrice().toString());
            vo.setName(product.getName());
            vo.setDiamond(product.getDiamondAmount().toString());
            return vo;
        }).collect(Collectors.toList());
    }
}
