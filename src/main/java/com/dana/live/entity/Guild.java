package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("guild")
public class Guild {
    /** 公会ID */
    @TableId("id")
    private String id;
    @TableField("dana_id")
    private String danaId;
    private String cover;
    /** 公会名称 */
    @TableField("name")
    private String name;
    /** 公会头像 */
    @TableField("avatar")
    private String avatar;
    /** 公会简介 */
    @TableField("description")
    private String description;
    /** 会长用户ID */
    @TableField("owner_id")
    private String ownerId;
    /** 成员数量 */
    @TableField("member_count")
    private Integer memberCount;
    @TableField("country_icon")
    private String countryIcon;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
    /** 状态：1-正常，0-解散 */
    @TableField("status")
    private Integer status;
}
