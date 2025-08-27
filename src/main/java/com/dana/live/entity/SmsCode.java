package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("sms_code")
public class SmsCode {
    /** 记录ID */
    @TableId("id")
    private Long id;
    /** 手机号 */
    @TableField("phone")
    private String phone;
    /** 验证码 */
    @TableField("code")
    private String code;
    /** 过期时间 */
    @TableField("expire_time")
    private Date expireTime;
}