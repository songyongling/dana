package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.EmojiService;
import com.dana.live.vo.EmojiModel;
import com.dana.live.vo.EmojiVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/party/tp/emoji")
public class EmojiController {

    @Autowired
    private EmojiService emojiService;

    /**
     * 获取表情包列表
     */
    @GetMapping("/getList")
    public Result<EmojiVo> getEmojiList(@RequestParam(name = "uid") String uid) {
        return Result.success(emojiService.getEmojiList(uid));
    }
}