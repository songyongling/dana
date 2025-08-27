package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户订阅变更日志表
 * 对应表：user_subscription_log
 */
@Data
@TableName("user_subscription_log")
public class UserSubscriptionLog {
    /** 日志ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 商品ID */
    @TableField("product_id")
    private String productId;
    /** 交易ID */
    @TableField("transaction_id")
    private String transactionId;
    /** 原始交易ID */
    @TableField("original_transaction_id")
    private String originalTransactionId;
    /** 变更前状态 */
    @TableField("old_status")
    private Integer oldStatus;
    /** 变更后状态 */
    @TableField("new_status")
    private Integer newStatus;
    /** 购买时间 */
    @TableField("purchase_date")
    private Date purchaseDate;
    /** 过期时间 */
    @TableField("expire_date")
    private Date expireDate;
    /** 是否自动续费 */
    @TableField("auto_renew")
    private Integer autoRenew;
    /** 是否首次购买 */
    @TableField("first_purchase")
    private Integer firstPurchase;
    /** 取消原因 */
    @TableField("cancellation_reason")
    private String cancellationReason;
    /** 客户端IP */
    @TableField("client_ip")
    private String clientIp;
    /** 用户代理 */
    @TableField("user_agent")
    private String userAgent;
    /** 记录时间 */
    @TableField("log_time")
    private Date logTime;
}
