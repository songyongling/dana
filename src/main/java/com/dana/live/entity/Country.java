package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;
import java.util.Date;

@Data
@TableName("country")
public class Country {
    @TableField("id")
    private Integer id; // 主键ID
    @TableField("code")
    private String code; // 国家代码（如CN、US）
    @TableField("name")
    private String name; // 国家名称（如中国、美国）
    @TableField("phone_code")
    private String phoneCode; // 电话区号（如+86、+1）
    @TableField("flag")
    private String flag; // 国旗图标URL
    @TableField("sort")
    private Integer sort; // 排序号
    @TableField("enabled")
    private Integer enabled; // 是否启用
    @TableField("create_time")
    private Date createTime; // 创建时间
    @TableField("update_time")
    private Date updateTime; // 更新时间
}
