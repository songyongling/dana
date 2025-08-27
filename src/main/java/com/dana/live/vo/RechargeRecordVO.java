package com.dana.live.vo;

import lombok.Data;

// 充值记录VO
@Data
public class RechargeRecordVO {
    private String id;
    private String orderId;
    private String amountStr; // 格式化金额
    private Integer type;
    private String typeDesc; // 类型描述
    private Integer channel;
    private String channelDesc; // 渠道描述
    private Integer status;
    private String statusDesc; // 状态描述
    private String createTimeStr; // 格式化时间
}
