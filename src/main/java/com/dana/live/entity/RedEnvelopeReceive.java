package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@Data
@TableName("red_envelope_receive")
public class RedEnvelopeReceive {
    /** 领取记录ID */
    @TableId("id")
    private Long id;
    /** 红包ID */
    @TableField("envelope_id")
    private Long envelopeId;
    /** 领取用户ID */
    @TableField("receiver_id")
    private Long receiverId;
    /** 领取金额 */
    @TableField("amount")
    private BigDecimal amount;
    /** 领取时间 */
    @TableField("receive_time")
    private Date receiveTime;
    /** 状态(1未领取 2已领取) */
    @TableField("status")
    private Integer status;
}
