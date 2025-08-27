package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

// 充值记录实体
@Data
@TableName("recharge_record")
public class RechargeRecord {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 订单ID */
    @TableField("order_id")
    private String orderId;
    /** 金额（人民币） */
    @TableField("amount")
    private BigDecimal amount;
    /** 充值类型：1-金币，2-钻石 */
    @TableField("type")
    private Integer type;
    /** 支付渠道：1-微信，2-支付宝，3-Apple Pay，4-Google Play */
    @TableField("channel")
    private Integer channel;
    /** 状态：0-待支付，1-支付成功，2-支付失败 */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 支付时间 */
    @TableField("pay_time")
    private Date payTime;
}
