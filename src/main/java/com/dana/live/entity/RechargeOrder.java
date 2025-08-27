package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

/**
 * 充值订单实体
 */
@Data
@TableName("recharge_order")
public class RechargeOrder implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 主键ID
     */
    @TableId("id")
    private String id;

    /**
     * 订单ID（业务唯一标识）
     */
    @TableField("order_id")
    private String orderId;

    /**
     * 用户ID
     */
    @TableField("user_id")
    private Long userId;

    /**
     * 充值金额（人民币，元）
     */
    @TableField("amount")
    private BigDecimal amount;

    /**
     * 支付渠道（1-合利宝，2-微信，3-支付宝，4-Apple Pay，5-Google Play）
     */
    @TableField("channel")
    private Integer channel;

    /**
     * 订单状态（0-待支付，1-支付成功，2-支付失败，3-已退款）
     */
    @TableField("status")
    private Integer status;

    /**
     * 订单类型（1-金币充值，2-钻石充值，3-VIP购买）
     */
    private Integer type;

    /**
     * 商品ID（关联内购商品表）
     */
    private String productId;

    /**
     * 外部交易ID（支付平台返回的交易号）
     */
    private String transactionId;

    /**
     * 客户端IP
     */
    private String clientIp;

    /**
     * 订单创建时间
     */
    @TableField("create_time")
    private Date createTime;

    /**
     * 支付完成时间
     */
    @TableField("pay_time")
    private Date payTime;

    /**
     * 订单失效时间
     */
    private Date expireTime;

    /**
     * 失败原因
     */
    @TableField("fail_reason")
    private String failReason;

    /**
     * 备注信息
     */
    private String remark;
}
