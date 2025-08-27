package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.*;
import com.dana.live.mapper.*;
import com.dana.live.service.RoomUserService;
import com.dana.live.vo.GiftWallVO;
import com.dana.live.vo.MedalVO;
import com.dana.live.vo.OtherInfoVO;
import com.dana.live.vo.TagVO;
import com.google.common.collect.Lists;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;

@Service
public class RoomUserServiceImpl implements RoomUserService {

    @Autowired
    private UserMapper userMapper;
    @Autowired
    private RoomMapper roomMapper;
    @Autowired
    private UserTagMapper userTagMapper;
    @Autowired
    private UserMedalMapper userMedalMapper;
    @Autowired
    private UserTitleMapper userTitleMapper;
    @Autowired
    private GiftWallMapper giftWallMapper;
    @Autowired
    private TagMapper tagMapper;
    @Autowired
    private MedalConfigMapper modelMapper;
    @Autowired
    private TitleConfigMapper titleConfigMapper;
    // ... 其它需要的Mapper

    @Override
    public OtherInfoVO getRoomUserInfo(String roomId, String userId) {
        OtherInfoVO vo = new OtherInfoVO();

        // 1. 查询用户基本信息
        User user = userMapper.selectById(userId);
        if (user == null) return null;
        vo.setUid(user.getId().toString());
        vo.setDanaId(user.getId().toString());
        vo.setNickname(user.getUsername());
        vo.setAvatar(user.getAvatar());
        vo.setSex(user.getSex());
        vo.setStatus(user.getStatus());
        vo.setDesc(user.getDesc());
        // ... 其它User表字段

        // 2. 查询房间信息
        Room room = roomMapper.selectById(roomId);
        if (room != null) {
            vo.setRid(room.getId());
            vo.setRoomTitle(room.getRoomName());
            vo.setPoster(room.getCoverUrl());
        }

        // 3. 查询标签
        List<UserTag> tags = userTagMapper.selectList(new QueryWrapper<UserTag>().eq("user_id", userId).orderByAsc("sort_order"));
        List<TagVO> tagVOList = Lists.newArrayList();
        tags.forEach(tag -> {
            Tag tag1 = tagMapper.selectById(tag.getId());
            TagVO tagVO = new TagVO();
            tagVO.setId(tag1.getId().longValue());
            tagVO.setTagName(tag1.getName());
            tagVO.setCreatedAt(tag1.getCreateTime().getTime());
            vo.getTags().add(tagVO);
        });
        vo.setTags(tagVOList);

        // 4. 查询勋章
        List<UserMedal> userMedals = userMedalMapper.selectList(new QueryWrapper<UserMedal>().eq("user_id", userId));
        List<MedalVO> medals = Lists.newArrayList();
        userMedals.forEach(medal -> {
            MedalConfig medalConfig = modelMapper.selectById(medal.getMedalId());
            MedalVO medalVO = new MedalVO();
            medalVO.setId(medalConfig.getId());
            medalVO.setMedalId(medalConfig.getId());
            medalVO.setName(medalConfig.getName());
            medalVO.setDescription(medalConfig.getDescription());
            medalVO.setPic(medalConfig.getIcon());
            medals.add(medalVO);
        });
        vo.setMedals(medals);

        // 5. 查询头衔

        // 6. 查询礼物墙

        // 7. 其它字段（如财富等级、贵族等级、粉丝数、关注数等）可根据实际业务补充
        vo.setFansNum(0);
        vo.setFollowNum(0);
        vo.setVisitorNum(0);
        vo.setImgs(Collections.emptyList());
        vo.setImgsSmall(Collections.emptyList());
        // ... 其它字段

        return vo;
    }
}
