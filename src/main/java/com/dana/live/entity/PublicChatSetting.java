package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("public_chat_setting")
public class PublicChatSetting {
    /** ID */
    @TableId("id")
    private Long id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 是否启用公共聊天(1是 0否) */
    @TableField("is_enabled")
    private Integer isEnabled;
    /** 禁言截止时间 */
    @TableField("mute_until")
    private Date muteUntil;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}