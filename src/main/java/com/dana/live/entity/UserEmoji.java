package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

@Data
@TableName("user_emoji")
public class UserEmoji {
    private Integer id;
    @TableField("user_id")
    private Long userId;
    @TableField("emoji_id")
    private Integer emojiId;
    @TableField("obtain_time")
    private Date obtainTime;
    private Integer status;

}
