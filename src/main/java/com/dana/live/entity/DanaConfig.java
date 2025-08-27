package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("dana_config")
public class DanaConfig {
    @TableId
    private Integer id;
    @TableField("public_chat_lucky_message_times")
    private Integer publicChatLuckyMessageTimes;
    @TableField("wealth_level_public_chat_limit")
    private Integer wealthLevelPublicChatLimit;
    @TableField("charm_level_public_chat_limit")
    private Integer charmLevelPublicChatLimit;
    @TableField("wealth_level_message_limit")
    private Integer wealthLevelMessageLimit;
    @TableField("charm_level_public_chat_limit")
    private Integer charmLevelMessageLimit;
    @TableField("vip_level_public_chat_limit")
    private Integer vipLevelPublicChatLimit;
    @TableField("vip_level_message_limit")
    private Integer vipLevelMessageLimit;
    @TableField("send_public_chat_picture_vip_level")
    private Integer sendPublicChatPictureVipLevel;
    @TableField("send_public_chat_picture_url")
    private String sendPublicChatPictureUrl;
    @TableField("snapchat_login")
    private Boolean snapchatLogin;
    @TableField("google_login_type")
    private Integer googleLoginType;
}
