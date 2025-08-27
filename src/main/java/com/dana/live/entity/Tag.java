package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("tag")
public class Tag {
    /** 标签ID */
    @TableId("id")
    private Integer id;
    /** 标签名称 */
    @TableField("name")
    private String name;
    /** 标签分类 */
    @TableField("category")
    private String category;
    /** 状态：1-启用，0-禁用 */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}
