package com.dana.live.dto;

import lombok.Data;

import java.util.Date;

@Data
public class GuildInfoDTO {
    private Long id; // 用户ID
    private String danaId; // 公会ID
    private String name; // 公会名称
    private String cover; // 公会头像
    private String guildDesc; // 公会简介
    private Integer members; // 公会成员数
    private String masterId; // 公会会长ID
    private String ownerName; // 公会会长名称
    private Date createAt; // 公会创建时间
    private String countryIcon; // 国家图标
    private Boolean master; // 是否是会长
    private String userRoleInGuild; // 当前用户在公会中的角色（如：会长、管理员、普通成员）
}
