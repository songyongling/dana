package com.dana.live.vo;

import lombok.Data;

@Data
public class LightListElementVO {
    private String giftId;
    private String title;
    private String price;
    private String spic; // 礼物图片URL
    private String num; // 数量
}
