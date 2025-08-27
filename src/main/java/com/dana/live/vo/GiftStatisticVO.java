package com.dana.live.vo;

import lombok.Data;

import java.util.Date;

/**
 * 礼物统计视图对象（用于统计用户收到的礼物信息）
 */
@Data
public class GiftStatisticVO {
    private String giftId; // 礼物ID
    private Integer totalCount; // 该礼物收到的总数量
    private Date latestSendTime; // 最近一次收到的时间
    private String latestSenderId; // 最近一次赠送者ID
}
