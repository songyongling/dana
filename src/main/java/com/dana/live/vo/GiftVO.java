package com.dana.live.vo;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class GiftVO {
    private Integer id;      // 礼物ID
    private Integer cid;     // 礼物分类ID
    private String title;    // 礼物名称
    private String description; // 礼物描述
    private Integer type;    // 礼物类型（1：普通，2：高级）
    private Integer price;   // 价格（单位：分）
    private Integer isShow;   // 是否显示（1：显示，2：隐藏）
    private Integer status;   // 状态（1：正常，2：下架）
    private Integer sort;    // 排序号
    private String spic;    // 礼物缩略图
    private Pic pic1x;
    private Pic pic2x;
    private Pic pic3x;
    private Object room;
    private String animation;
    private Object label;
    private Object intro;
    private Object introUrl;
    private Object numOptions;
    private Long createdAt;
    private Long updatedAt;
    private AnimationExtra animationExtra;
    private Object animationExtraDto;
    private Integer total;
    private Integer hasDays;

    @Data
    @AllArgsConstructor
    public static class Pic {
        private String url;
        private String width;
        private String height;
    }

    @Data
    public static class Memo {
        private String isMagicBox;
        private Object MagicBoxGifts;
        private Object MagicExplicitBoxGifts;
        private Object MagicBoxTitle;
        private Object MagicBoxUrl;
    }

    @Data
    public static class AnimationExtra {
        private Integer isUpgrade;
        private List<UpgradeItems> upgradeItems;
    }

    @Data
    public static class UpgradeItems {
        private Integer triggerNum;
        private String triggerUrl;
        private String type;
        private String url_md5;
    }
}
