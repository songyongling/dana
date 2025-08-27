package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

@Data
@TableName("wealth_level_config")
public class WealthLevelConfig {
    /** 等级 */
    @TableId("level")
    private Integer level;
    /** 等级名称 */
    @TableField("name")
    private String name;
    /** 等级图标 */
    @TableField("icon")
    private String icon;
    /** 所需财富值 */
    @TableField("required_wealth")
    private Long requiredWealth;
    /** 特权列表（JSON） */
    @TableField("privileges")
    private String privileges;
}
