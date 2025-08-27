package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.Emoji;
import com.dana.live.entity.EmojiTabRelation;
import com.dana.live.entity.UserEmoji;
import com.dana.live.mapper.EmojiMapper;
import com.dana.live.mapper.EmojiTabMapper;
import com.dana.live.mapper.EmojiTabRelationMapper;
import com.dana.live.mapper.UserEmojiMapper;
import com.dana.live.service.EmojiService;
import com.dana.live.vo.EmojiModel;
import com.dana.live.vo.EmojiTab;
import com.dana.live.vo.EmojiVo;
import com.google.common.collect.Lists;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.LinkedList;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class EmojiServiceImpl implements EmojiService {
    @Autowired
    private EmojiMapper emojiMapper;

    @Autowired
    private UserEmojiMapper userEmojiMapper;

    @Autowired
    private EmojiTabRelationMapper emojiTabRelationMapper;

    @Autowired
    private EmojiTabMapper emojiTabMapper;

    @Override
    public EmojiVo getEmojiList(String uid) {
        // 1. 查询用户拥有的表情ID
        List<UserEmoji> userEmojis = userEmojiMapper.selectList(new QueryWrapper<UserEmoji>().eq("user_id", uid));
        List<Integer> emojiIds = userEmojis.stream().map(UserEmoji::getEmojiId).collect(Collectors.toList());

        // 2. 查询所有表情详情
        List<Emoji> emojis = emojiIds.isEmpty() ? Lists.newArrayList() : emojiMapper.selectBatchIds(emojiIds);

        // 3. 转换为 EmojiModel
        List<EmojiModel> emojiList = emojis.stream().map(e -> {
            EmojiModel model = new EmojiModel();
            model.setId(e.getId());
            model.setName(e.getName());
            model.setUrl(e.getUrl());
            model.setVip(e.getVip());
            model.setTagId(e.getTagId());
            model.setStatus(e.getStatus());
            model.setSort(e.getSort());
            model.setImg(e.getImg());
            model.setType(e.getType());
            model.setErrorMessage(e.getErrorMessage());
            return model;
        }).collect(Collectors.toList());

        // 4. 查询所有分组
        List<EmojiTab> emojiTabs = new LinkedList<>();
        // 4.1 查询所有 tab
        List<com.dana.live.entity.EmojiTab> tabs = emojiTabMapper.selectList(null);
        // 4.2 查询所有 tab-emoji 关系
        List<EmojiTabRelation> relations = emojiTabRelationMapper.selectList(null);

        for (com.dana.live.entity.EmojiTab tab : tabs) {
            EmojiTab voTab = new EmojiTab();
            voTab.setId(tab.getId());
            voTab.setName(tab.getName());
            voTab.setUrl(tab.getUrl());
            voTab.setSort(tab.getSort());
            voTab.setContent(tab.getContent());
            // 组装该分组下的 emojiList
            List<Integer> tabEmojiIds = relations.stream()
                    .filter(r -> r.getTabId().equals(tab.getId()))
                    .map(EmojiTabRelation::getEmojiId)
                    .collect(Collectors.toList());
            List<EmojiModel> tabEmojiList = emojiList.stream()
                    .filter(e -> tabEmojiIds.contains(e.getId()))
                    .collect(Collectors.toList());
            voTab.setEmojiList(tabEmojiList);
            emojiTabs.add(voTab);
        }

        // 5. 组装 EmojiVo
        EmojiVo emojiVo = new EmojiVo();
        emojiVo.setEmojiList(emojiList);
        emojiVo.setEmojiTabs(emojiTabs);
        return emojiVo;
    }
} 