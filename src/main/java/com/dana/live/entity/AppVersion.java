package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("app_version")
public class AppVersion {
    @TableId
    @TableField("id")
    private Integer id;
    @TableField("app_type")
    private Integer appType;
    @TableField("version_code")
    private Integer versionCode;
    @TableField("version_name")
    private String versionName;
    @TableField("download_url")
    private String downloadUrl;
    @TableField("update_content")
    private String updateContent;
    @TableField("force_update")
    private Integer forceUpdate;
    @TableField("status")
    private Integer status;
    @TableField("release_time")
    private Date releaseTime;
}
