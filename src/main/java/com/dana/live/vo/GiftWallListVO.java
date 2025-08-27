package com.dana.live.vo;

import lombok.Data;

import java.util.List;

@Data
public class GiftWallListVO {
    private List<LightListElementVO> lightList; // 已点亮礼物列表
    private List<LightListElementVO> notIlluminatedList; // 未点亮礼物列表
    private String lightListCount; // 已点亮礼物数量
    private String notLightListCount; // 未点亮礼物数量
}
