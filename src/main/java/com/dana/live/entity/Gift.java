package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import lombok.Data;

import java.util.Date;

@Data
@TableName("gift")
public class Gift {
    @TableId("id")
    private Integer id;          // 礼物ID
    @TableField("name")
    private String name;        // 礼物名称
    @TableField("icon")
    private String icon;        // 礼物图标
    @TableField("description")
    private String description; // 礼物描述
    @TableField("price")
    private Long price;         // 价格（虚拟币）
    @TableField("type")
    private Integer type;        // 类型：1-普通，2-特效，3-稀有
    @TableField("status")
    private Integer status;      // 状态：1-启用，0-禁用
    @TableField("create_time")
    private Date createTime;    // 创建时间
    @TableField("update_time")
    private Date updateTime;    // 更新时间
    @TableField("category_id")
    private Integer categoryId;
    @TableField("sort")
    private Integer sort;
    @TableField("pic1x_url")
    private String pic1xUrl;
    @TableField("pic1x_width")
    private String pic1xWidth;
    @TableField("pic1x_height")
    private String pic1xHeight;
    @TableField("pic2x_url")
    private String pic2xUrl;
    @TableField("pic2x_width")
    private String pic2xWidth;
    @TableField("pic2x_height")
    private String pic2xHeight;
    @TableField("animation")
    private String animation;
    @TableField("small_icon")
    private String smallIcon; // JSON数组字符串
    @TableField("label_img")
    private String labelImg;
    @TableField("label_h5_url")
    private String labelH5Url;
    @TableField("combo")
    private Integer combo;
    @TableField("week_gift")
    private Boolean weekGift;
    @TableField("gift_open_noble_level")
    private String giftOpenNobleLevel;
    @TableField("gift_open_level")
    private String giftOpenLevel;
    @TableField("gift_start_time")
    private String giftStartTime;
    @TableField("gift_end_time")
    private String giftEndTime;
    @TableField("total")
    private Integer total;
}
