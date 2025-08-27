package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

@Data
@TableName("emoji_tab_relation")
public class EmojiTabRelation {
    @TableId(type = IdType.AUTO)
    private Long id;
    @TableField("tab_id")
    private Integer tabId;
    @TableField("emoji_id")
    private Integer emojiId;
} 