package com.dana.live.dto;

import lombok.Data;

import java.util.List;

@Data
public class GiftDTO {
    private String id;
    private String cid;
    private String title;
    private String type;
    private String price;
    private Integer isShow;
    private Integer sort;
    private PicDTO pic1x;
    private PicDTO pic2x;
    private String animation;
    private List<String> smallIcon;
    private String labelImg;
    private String labelH5Url;
    private Integer combo;
    private Boolean weekGift;
    private String giftOpenNobleLevel;
    private String giftOpenLevel;
    private String giftStartTime;
    private String giftEndTime;
    private Integer total;

    @Data
    public static class PicDTO {
        private String url;
        private String width;
        private String height;
    }
}
