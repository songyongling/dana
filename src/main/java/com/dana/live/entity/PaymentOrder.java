package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@Data
@TableName("payment_order")
public class PaymentOrder {
    /** 订单ID */
    @TableId("order_id")
    private String orderId;
    /** 用户ID */
    @TableField("user_id")
    private String userId;
    /** 商品ID */
    @TableField("product_id")
    private String productId;
    /** 金额 */
    @TableField("amount")
    private BigDecimal amount;
    /** 交易ID */
    @TableField("transaction_id")
    private String transactionId;
    /** 订单状态：0-待支付，1-支付成功，2-支付失败 */
    @TableField("status")
    private Integer status;
    /** 支付平台 */
    @TableField("platform")
    private String platform;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 支付时间 */
    @TableField("pay_time")
    private Date payTime;
    /** 金币数量 */
    @TableField("coin_amount")
    private Long coinAmount;
    /** 钻石数量 */
    @TableField("diamond_amount")
    private Long diamondAmount;
}
