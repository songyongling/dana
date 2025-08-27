package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.math.BigDecimal;

@Data
@TableName("payment_product")
public class PaymentProduct {
    /** 商品ID */
    @TableId("product_id")
    private String productId;
    /** 商品名称 */
    @TableField("name")
    private String name;
    /** 币种 */
    private String currency;
    /** 商品描述 */
    @TableField("description")
    private String description;
    /** 价格 */
    @TableField("price")
    private BigDecimal price;
    /** 金币数量 */
    @TableField("coin_amount")
    private Long coinAmount;
    /** 钻石数量 */
    @TableField("diamond_amount")
    private Long diamondAmount;
    /** 商品类型：1-金币，2-钻石，3-VIP */
    @TableField("type")
    private Integer type;
    /** 状态：1-启用，0-禁用 */
    @TableField("status")
    private Integer status;
    /** 平台：google/apple */
    @TableField("platform")
    private String platform;
}
