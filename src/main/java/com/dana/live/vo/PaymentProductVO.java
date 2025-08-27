package com.dana.live.vo;

import lombok.Data;

/**
 * 内购商品视图对象
 */
@Data
public class PaymentProductVO {
    private String id;
    private String description;
    private String currency;
    private String price;
    private String name;
    private String diamond;
}