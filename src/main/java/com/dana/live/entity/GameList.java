package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;
import java.util.Date;

@Data
@TableName("game_list")
public class GameList {
    @TableId("id")
    private Integer id;
    @TableField("game_id")
    private String gameId;
    @TableField("game_platform")
    private String gamePlatform;
    @TableField("game_name")
    private String gameName;
    @TableField("game_icon")
    private String gameIcon;
    @TableField("game_link")
    private String gameLink;
    @TableField("scale")
    private String scale;
    @TableField("seq")
    private Integer seq;
    @TableField("status")
    private Integer status;
    @TableField("create_time")
    private Date createTime;
    @TableField("update_time")
    private Date updateTime;
} 