package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@Data
@TableName("red_envelope")
public class RedEnvelope {
    /** 红包ID */
    @TableId("id")
    private Long id;
    /** 发红包用户ID */
    @TableField("sender_id")
    private Long senderId;
    /** 红包总金额 */
    @TableField("amount")
    private BigDecimal amount;
    /** 红包个数 */
    @TableField("quantity")
    private Integer quantity;
    /** 剩余金额 */
    @TableField("remaining_amount")
    private BigDecimal remainingAmount;
    /** 剩余个数 */
    @TableField("remaining_quantity")
    private Integer remainingQuantity;
    /** 红包类型(1普通红包 2拼手气红包) */
    @TableField("type")
    private Integer type;
    /** 状态(1未过期可领取 2已领完 3已过期) */
    @TableField("status")
    private Integer status;
    /** 过期时间 */
    @TableField("expire_time")
    private Date expireTime;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}