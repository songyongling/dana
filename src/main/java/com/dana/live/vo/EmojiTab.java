package com.dana.live.vo;

import lombok.Data;

import java.util.List;

@Data
public class EmojiTab {
    private Integer id;
    private String name;
    private String url;
    private Integer sort;
    private String content;
    private List<EmojiModel> emojiList;

}
