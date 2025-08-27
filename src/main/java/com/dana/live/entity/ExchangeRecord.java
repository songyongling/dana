package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("exchange_record")
public class ExchangeRecord {
    @TableField("id")
    private String id;
    @TableField("user_id")
    private Long userId;
    @TableField("exchange_type")
    private Integer exchangeType; // 兑换类型：1-钻石换金币，2-金币换钻石
    @TableField("amount_out")
    private Long amountOut; // 支出数量
    @TableField("amount_in")
    private Long amountIn; // 收入数量
    @TableField("exchange_rate")
    private Integer exchangeRate; // 兑换比例
    @TableField("create_time")
    private Date createTime;
}
