package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

@Data
@TableName("message_chat_setting")
public class MessageChatSetting {
    /** 用户ID */
    @TableId("user_id")
    private Long userId;
    /** 是否启用消息聊天(1启用 0禁用) */
    @TableField("is_enabled")
    private Boolean isEnabled;
    /** 屏蔽的用户ID列表(逗号分隔) */
    @TableField("blocked_user_ids")
    private String blockedUserIds;
    /** 隐私级别(0-所有人 1-仅关注 2-仅好友) */
    @TableField("privacy_level")
    private Integer privacyLevel;
    /** 更新时间 */
    @TableField("update_time")
    private java.util.Date updateTime;
}