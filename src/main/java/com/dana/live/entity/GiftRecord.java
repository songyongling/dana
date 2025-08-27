package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("gift_record")
public class GiftRecord {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 赠送者ID */
    @TableField("sender_id")
    private String senderId;
    /** 赠送者名称 */
    @TableField("sender_name")
    private String senderName;
    /** 接收者ID */
    @TableField("receiver_id")
    private String receiverId;
    /** 礼物ID */
    @TableField("gift_id")
    private String giftId;
    /** 数量 */
    @TableField("count")
    private Integer count;
    /** 总消耗 */
    @TableField("total_cost")
    private Long totalCost;
    /** 赠送时间 */
    @TableField("create_time")
    private Date createTime;
}