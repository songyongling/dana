package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.entity.ImUser;
import com.dana.live.entity.MessageChatSetting;
import com.dana.live.entity.PublicChatSetting;
import com.dana.live.service.ImService;
import com.dana.live.service.MessageChatSettingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/v1")
public class ImController {

    @Autowired
    private ImService imService;

    @Autowired
    private MessageChatSettingService settingService;

    /**
     * 获取IM用户签名
     */
    @GetMapping("/momentsmessage/imaction/initsig")
    public Result<Map<String, Object>> getImUserSig() {
        String userSig = imService.generateImUserSig();
        Map<String, Object> result = new HashMap<>();
        result.put("userSig", userSig);
        return Result.success(result);
    }

    /**
     * 初始化IM用户信息
     */
    @PostMapping("/account/im/init")
    public Result<ImUser> initImUser(
            @RequestParam("userId") Long userId,
            @RequestParam("nickname") String nickname,
            @RequestParam("avatar") String avatar,
            @RequestParam("gender") Integer gender) {

        ImUser imUser = imService.initImUser(userId, nickname, avatar, gender);
        return Result.success(imUser);
    }

    /**
     * 启用/禁用公共聊天
     */
    @PostMapping("/account/im/enablePublicChat")
    public Result<PublicChatSetting> enablePublicChat(
            @RequestParam("userId") Long userId,
            @RequestParam("enable") Boolean enable) {

        PublicChatSetting setting = imService.enablePublicChat(userId, enable);
        return Result.success(setting);
    }

    /**
     * 获取消息设置
     */
    @GetMapping("/getMessageSetting")
    public Result<MessageChatSetting> getMessageSetting(
            @RequestParam("userId") Long userId) {

        MessageChatSetting setting = settingService.getSetting(userId);
        return Result.success(setting);
    }

    /**
     * 屏蔽用户
     */
    @PostMapping("/blockUser")
    public Result<Boolean> blockUser(
            @RequestParam("userId") Long userId,
            @RequestParam("blockedUserId") Long blockedUserId) {

        settingService.blockUser(userId, blockedUserId);
        return Result.success(true);
    }

    /**
     * 解除屏蔽用户
     */
    @PostMapping("/unblockUser")
    public Result<Boolean> unblockUser(
            @RequestParam("userId") Long userId,
            @RequestParam("blockedUserId") Long blockedUserId) {

        settingService.unblockUser(userId, blockedUserId);
        return Result.success(true);
    }
}