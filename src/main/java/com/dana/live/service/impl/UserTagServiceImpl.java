package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.dana.live.dto.TagDTO;
import com.dana.live.dto.UpdateUserTagRequestDTO;
import com.dana.live.entity.Tag;
import com.dana.live.entity.UserTag;
import com.dana.live.mapper.TagMapper;
import com.dana.live.mapper.UserTagMapper;
import com.dana.live.service.UserTagService;
import com.dana.live.utils.UserUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class UserTagServiceImpl implements UserTagService {

    @Autowired
    private TagMapper tagMapper;

    @Autowired
    private UserTagMapper userTagMapper;

    @Override
    public List<TagDTO> getAllTags() {
        // 查询所有启用的标签
        LambdaQueryWrapper<Tag> queryWrapper = Wrappers.lambdaQuery(Tag.class)
                .eq(Tag::getStatus, 1)
                .orderByAsc(Tag::getId);
        List<Tag> tags = tagMapper.selectList(queryWrapper);

        // 转换为DTO
        return tags.stream().map(tag -> {
            TagDTO dto = new TagDTO();
            BeanUtils.copyProperties(tag, dto);
            dto.setIsSelected(false); // 默认未选中
            return dto;
        }).collect(Collectors.toList());
    }

    @Override
    public List<TagDTO> getUserTags() {
        // 查询用户已选择的标签ID
        Long userId = UserUtils.getCurrentUserId();
        List<Integer> userTagIds = userTagMapper.selectTagIdsByUserId(userId);

        if (CollectionUtils.isEmpty(userTagIds)) {
            return Collections.emptyList();
        }

        // 查询标签详情并转换为DTO
        LambdaQueryWrapper<Tag> queryWrapper = Wrappers.lambdaQuery(Tag.class)
                .in(Tag::getId, userTagIds)
                .eq(Tag::getStatus, 1);
        List<Tag> tags = tagMapper.selectList(queryWrapper);

        return tags.stream().map(tag -> {
            TagDTO dto = new TagDTO();
            BeanUtils.copyProperties(tag, dto);
            dto.setIsSelected(true); // 已选中
            return dto;
        }).collect(Collectors.toList());
    }

    @Transactional
    @Override
    public void updateUserTags(UpdateUserTagRequestDTO request) {
        String userId = request.getUserId();
        List<Integer> newTagIds = request.getTagIds();

        // 1. 查询用户当前已选择的标签ID
        List<Integer> oldTagIds = userTagMapper.selectTagIdsByUserId(Long.valueOf(userId));

        // 2. 计算需要删除的标签（旧标签中有但新标签中没有的）
        List<Integer> tagsToDelete = oldTagIds.stream()
                .filter(tagId -> !newTagIds.contains(tagId))
                .collect(Collectors.toList());

        // 3. 计算需要新增的标签（新标签中有但旧标签中没有的）
        List<Integer> tagsToAdd = newTagIds.stream()
                .filter(tagId -> !oldTagIds.contains(tagId))
                .collect(Collectors.toList());

        // 4. 删除不需要的标签
        if (!tagsToDelete.isEmpty()) {
            LambdaUpdateWrapper<UserTag> updateWrapper = Wrappers.lambdaUpdate(UserTag.class)
                    .eq(UserTag::getUserId, userId)
                    .in(UserTag::getTagId, tagsToDelete);
            userTagMapper.delete(updateWrapper);
        }

        // 5. 新增选中的标签
        if (!tagsToAdd.isEmpty()) {
            Date now = new Date();
            List<UserTag> userTags = tagsToAdd.stream().map(tagId -> {
                UserTag userTag = new UserTag();
                userTag.setUserId(Long.valueOf(userId));
                userTag.setTagId(tagId);
                userTag.setSortOrder(tagId); // 简单按标签ID排序
                userTag.setCreateTime(now);
                return userTag;
            }).collect(Collectors.toList());

            userTags.forEach(userTag -> userTagMapper.insert(userTag));
        }
    }
}
