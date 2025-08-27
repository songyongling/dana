package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("guild_member")
public class GuildMember {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 公会ID */
    @TableField("guild_id")
    private String guildId;
    /** 成员用户ID */
    @TableField("user_id")
    private Long userId;
    /** 角色：OWNER-会长，ADMIN-管理员，MEMBER-普通成员 */
    @TableField("role")
    private String role;
    /** 加入时间 */
    @TableField("join_time")
    private Date joinTime;
    /** 状态：1-正常，0-已退出 */
    @TableField("status")
    private Integer status;
}
