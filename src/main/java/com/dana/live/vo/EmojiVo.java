package com.dana.live.vo;

import lombok.Data;

import java.util.List;

@Data
public class EmojiVo {
    private List<EmojiModel> emojiList;

    private List<EmojiTab> emojiTabs;
}
