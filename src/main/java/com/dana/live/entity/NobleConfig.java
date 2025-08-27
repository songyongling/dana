package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("noble_level_config")
public class NobleConfig {
    /** 贵族等级（1-10） */
    @TableId("level")
    private Integer level;
    /** 等级名称 */
    @TableField("name")
    private String name;
    /** 等级图标 */
    @TableField("icon")
    private String icon;
    /** 等级描述 */
    @TableField("description")
    private String description;
    /** 所需积分 */
    @TableField("required_points")
    private Long requiredPoints;
    /** 特权列表（JSON格式） */
    @TableField("privileges")
    private String privileges;
    /** 有效期（天，-1=永久） */
    @TableField("validity_days")
    private Integer validityDays;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}
