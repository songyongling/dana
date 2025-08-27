package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("im_user")
public class ImUser {
    /** ID */
    @TableId("id")
    private Long id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** IM系统用户ID */
    @TableField("im_user_id")
    private String imUserId;
    /** IM用户签名 */
    @TableField("im_user_sig")
    private String imUserSig;
    /** 昵称 */
    @TableField("nickname")
    private String nickname;
    /** 头像 */
    @TableField("avatar")
    private String avatar;
    /** 性别(0未知 1男 2女) */
    @TableField("gender")
    private Integer gender;
    /** 状态(1正常 0禁用) */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}