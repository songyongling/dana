package com.dana.live.service.impl;

import com.dana.live.dto.GuildInfoDTO;
import com.dana.live.entity.Guild;
import com.dana.live.entity.GuildMember;
import com.dana.live.entity.User;
import com.dana.live.mapper.GuildMapper;
import com.dana.live.mapper.GuildMemberMapper;
import com.dana.live.mapper.UserMapper;
import com.dana.live.service.GuildInfoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class GuildInfoServiceImpl implements GuildInfoService {

    @Autowired
    private GuildMemberMapper guildMemberMapper;

    @Autowired
    private GuildMapper guildMapper;

    @Autowired
    private UserMapper userMapper;

    @Override
    public GuildInfoDTO getGuildInfoByUserId(String userId) {
        // 1. 查询用户是否属于某个公会（状态正常的成员）
        GuildMember member = guildMemberMapper.selectValidMemberByUserId(userId);
        if (member == null) {
            // 用户未加入任何公会，返回null或空对象
            return null;
        }

        // 2. 查询公会基本信息
        Guild guild = guildMapper.selectById(member.getGuildId());
        if (guild == null || guild.getStatus() != 1) {
            // 公会不存在或已解散
            return null;
        }

        // 3. 查询公会会长信息
        User ownerUser = userMapper.selectById(guild.getOwnerId());
        String ownerName = ownerUser != null ? ownerUser.getUsername() : "";

        // 4. 构建返回DTO
        GuildInfoDTO dto = new GuildInfoDTO();
        dto.setId(Long.valueOf(guild.getId()));
        dto.setDanaId(guild.getDanaId());
        dto.setName(guild.getName());
        dto.setCover(guild.getCover());
        dto.setGuildDesc(guild.getDescription());
        dto.setMembers(guild.getMemberCount());
        dto.setMasterId(guild.getOwnerId());
        dto.setOwnerName(ownerName);
        dto.setCountryIcon(guild.getCountryIcon());
        dto.setCreateAt(guild.getCreateTime());
        dto.setMaster("OWNER".equalsIgnoreCase(member.getRole()));
        dto.setUserRoleInGuild(member.getRole());

        return dto;
    }
}
