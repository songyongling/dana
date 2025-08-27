package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("room_tag")
public class RoomTag {
    /** 标签ID */
    @TableId("id")
    private Integer id;
    /** 标签名称 */
    @TableField("name")
    private String tagName;
    /** 排序 */
    @TableField("sort")
    private Integer sort;
    /** 状态(1有效 0无效) */
    @TableField("status")
    private Integer status;
    private String color;
    @TableField("pic_small")
    private String picSmall;
    private String pic;
    @TableField("create_time")
    private Date createTime;
}