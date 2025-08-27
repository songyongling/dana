package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户钱包表
 * 对应表：user_wallet
 */
@Data
@TableName("user_wallet")
public class UserWallet {
    /** ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 金币数量 */
    @TableField("gold")
    private Long gold;
    /** 钻石数量 */
    @TableField("diamond")
    private Long diamond;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}