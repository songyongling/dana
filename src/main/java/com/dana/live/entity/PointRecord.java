package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("point_record")
public class PointRecord {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 变动金额（正数=增加，负数=扣减） */
    @TableField("amount")
    private Long amount;
    /** 变动类型 */
    @TableField("type")
    private String type;
    /** 备注 */
    @TableField("remark")
    private String remark;
    /** 变动前积分 */
    @TableField("before_points")
    private Long beforePoints;
    /** 变动后积分 */
    @TableField("after_points")
    private Long afterPoints;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}
