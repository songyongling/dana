package com.dana.live.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.dana.live.entity.MessageChatSetting;
import com.dana.live.mapper.MessageChatSettingMapper;
import com.dana.live.service.MessageChatSettingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

@Service
public class MessageChatSettingServiceImpl extends ServiceImpl<MessageChatSettingMapper, MessageChatSetting> implements MessageChatSettingService {

    @Autowired
    private MessageChatSettingMapper settingMapper;

    @Override
    public MessageChatSetting getSetting(Long userId) {
        return settingMapper.selectById(userId);
    }

    @Override
    @Transactional
    public void blockUser(Long userId, Long blockedUserId) {
        MessageChatSetting setting = getSetting(userId);
        if (setting == null) {
            setting = new MessageChatSetting();
            setting.setUserId(userId);
            setting.setIsEnabled(true);
            setting.setBlockedUserIds(blockedUserId.toString());
            settingMapper.insert(setting);
        } else {
            Set<Long> blockedSet = parseBlockedUserIds(setting.getBlockedUserIds());
            blockedSet.add(blockedUserId);
            setting.setBlockedUserIds(convertToCommaString(blockedSet));
            settingMapper.updateById(setting);
        }
    }

    @Override
    @Transactional
    public void unblockUser(Long userId, Long blockedUserId) {
        MessageChatSetting setting = getSetting(userId);
        if (setting != null && setting.getBlockedUserIds() != null) {
            Set<Long> blockedSet = parseBlockedUserIds(setting.getBlockedUserIds());
            blockedSet.remove(blockedUserId);
            setting.setBlockedUserIds(convertToCommaString(blockedSet));
            settingMapper.updateById(setting);
        }
    }

    private Set<Long> parseBlockedUserIds(String blockedUserIds) {
        Set<Long> result = new HashSet<>();
        if (blockedUserIds != null && !blockedUserIds.isEmpty()) {
            Arrays.stream(blockedUserIds.split(","))
                    .map(Long::parseLong)
                    .forEach(result::add);
        }
        return result;
    }

    private String convertToCommaString(Set<Long> userIds) {
        if (userIds == null || userIds.isEmpty()) {
            return "";
        }
        return String.join(",", userIds.stream().map(Object::toString).toArray(String[]::new));
    }
}