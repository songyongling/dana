package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.entity.*;
import com.dana.live.service.GreetingService;
import com.dana.live.service.InteractionService;
import com.dana.live.service.QuickMessageService;
import com.dana.live.service.GlobalMessageService;
import com.dana.live.service.SystemMessageService;
import com.dana.live.vo.ChatSysMsgVO;
import com.dana.live.vo.RoomGlobalMsgEntity;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1")
public class MessageController {

    @Autowired
    private GreetingService greetingService;

    @Autowired
    private InteractionService interactionService;

    @Autowired
    private QuickMessageService quickMessageService;

    @Autowired
    private GlobalMessageService globalMessageService;

    @Autowired
    private SystemMessageService systemMessageService;

    /**
     * 新用户打招呼列表
     */
    @GetMapping("/sayHi/list")
    public Result<List<Greeting>> getGreetingList(
            @RequestParam("userId") Long userId,
            @RequestParam(value = "pageSize", defaultValue = "20") Integer pageSize,
            @RequestParam(value = "pageNum", defaultValue = "1") Integer pageNum) {

        List<Greeting> list = greetingService.getGreetingList(userId, pageSize, pageNum);
        return Result.success(list);
    }

    /**
     * 互动消息列表
     */
    @GetMapping("/interact/getList")
    public Result<List<Interaction>> getInteractionList(
            @RequestParam("userId") Long userId,
            @RequestParam(value = "pageSize", defaultValue = "20") Integer pageSize,
            @RequestParam(value = "pageNum", defaultValue = "1") Integer pageNum) {

        List<Interaction> list = interactionService.getInteractionList(userId, pageSize, pageNum);
        return Result.success(list);
    }

    /**
     * 获取最新互动消息
     */
    @GetMapping("/interact/findLast")
    public Result<Interaction> getLatestInteraction(
            @RequestParam("userId") Long userId) {

        Interaction interaction = interactionService.getLatestInteraction(userId);
        return Result.success(interaction);
    }

    /**
     * 获取快捷消息列表
     */
    @GetMapping("/imQuickSay/init")
    public Result<List<QuickMessage>> getQuickMessageList(
            @RequestParam("userId") Long userId) {

        List<QuickMessage> list = quickMessageService.getQuickMessageList(userId);
        return Result.success(list);
    }

    /**
     * 快捷消息删除
     */
    @PostMapping("/imQuickSay/sayDel")
    public Result<Boolean> deleteQuickMessage(
            @RequestParam("userId") Long userId,
            @RequestParam("messageId") Long messageId) {

        boolean result = quickMessageService.deleteQuickMessage(userId, messageId);
        return Result.success(result);
    }

    /**
     * 快捷消息保存
     */
    @PostMapping("/imQuickSay/saySave")
    public Result<QuickMessage> saveQuickMessage(
            @RequestParam("userId") Long userId,
            @RequestParam("content") String content,
            @RequestParam(value = "sort", required = false) Integer sort) {

        QuickMessage message = quickMessageService.saveQuickMessage(userId, content, sort);
        return Result.success(message);
    }

    /**
     * 世界消息列表
     */
    @GetMapping("/api/v1/room/getGlobalMsgList")
    public Result<RoomGlobalMsgEntity> getGlobalMsgList(
            @RequestParam("seconds") String seconds,
            @RequestParam(value = "replace", defaultValue = "0") String replace) {
        return Result.success(globalMessageService.getGlobalMsgList(seconds, replace));
    }

    /**
     * 获取全站公屏消息
     */
    @GetMapping("/api/v1/msg/getChatSysMsg")
    public Result<List<ChatSysMsgVO>> getChatSysMsg(@RequestParam("tm") String tm) {
        return Result.success(systemMessageService.getChatSysMsg(tm));
    }
}