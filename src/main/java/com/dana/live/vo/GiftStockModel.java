package com.dana.live.vo;

import lombok.Data;

import java.util.List;

@Data
public class GiftStockModel {
    private List<GiftVO> giftList;
    private Integer diamondNum;
}
