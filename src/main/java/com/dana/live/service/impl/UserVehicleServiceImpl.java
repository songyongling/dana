package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.dto.UserPropDTO;
import com.dana.live.entity.UserProp;
import com.dana.live.entity.VirtualProp;
import com.dana.live.mapper.UserPropMapper;
import com.dana.live.mapper.VirtualPropMapper;
import com.dana.live.service.UserVehicleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class UserVehicleServiceImpl implements UserVehicleService {

    @Autowired
    private UserPropMapper userPropMapper;

    @Autowired
    private VirtualPropMapper virtualPropMapper;

    @Override
    public List<UserPropDTO> getUserWearingVehicle(String userId) {
        // 1. 查询用户当前佩戴的座驾（type=vehicle，isWearing=1，status=1）
        QueryWrapper<UserProp> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("user_id", userId)
                .eq("is_wearing", 1) // 正在佩戴
                .eq("status", 1); // 道具有效
        List<UserProp> userProp = userPropMapper.selectList(queryWrapper);

        // 2. 未佩戴座驾
        if (userProp == null || userProp.isEmpty()) {
            return null;
        }

        return userProp.stream().map(userPropItem -> {
            // 3. 查询道具详情
            VirtualProp prop = virtualPropMapper.selectById(userPropItem.getPropId());
            if (prop == null || !"vehicle".equals(prop.getType()) || prop.getStatus() != 1) {
                return null; // 道具不存在或类型不符
            }
            // 4. 转换为DTO
            return convertToDTO(userPropItem, prop);
        }).collect(Collectors.toList());
    }

    // 转换为DTO
    private UserPropDTO convertToDTO(UserProp userProp, VirtualProp prop) {
        UserPropDTO dto = new UserPropDTO();
        dto.setUid(userProp.getUserId().toString());
        dto.setDid(userProp.getPropId());
        dto.setTitle(prop.getName());
        dto.setBody(new UserPropDTO.Body(prop.getIntro(), prop.getUrl(), prop.getMp4Url(), prop.getWelcome(), null));
        dto.setType(prop.getTypeCode());
        dto.setStatus(prop.getStatus());
        dto.setCreateAt(userProp.getObtainTime());
        dto.setEndTime(userProp.getExpireTime());
        dto.setUpdateAt(userProp.getUpdateAt());
        dto.setDays((int) ((dto.getEndTime().getTime() - dto.getCreateAt().getTime()) / (1000 * 60 * 60 * 24)));
        return dto;
    }
}