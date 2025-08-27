package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户展馆贡献记录表
 * 对应表：user_exhibition_contribution
 */
@Data
@TableName("user_exhibition_contribution")
public class UserExhibitionContribution {
    /** 记录ID */
    @TableId("id")
    private Long id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 展馆ID */
    @TableField("exhibition_id")
    private Integer exhibitionId;
    /** 总贡献值 */
    @TableField("total_value")
    private Integer totalValue;
    /** 最后更新时间 */
    @TableField("last_update_time")
    private Date lastUpdateTime;
}
