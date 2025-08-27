package com.dana.live.service.impl;

import com.dana.live.service.TitleService;
import com.dana.live.vo.MedalConfigModel;
import com.dana.live.vo.MedalModel;
import org.springframework.stereotype.Service;
import com.dana.live.entity.DressConfig;
import com.dana.live.entity.UserDress;
import com.dana.live.mapper.DressConfigMapper;
import com.dana.live.mapper.UserDressMapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.dana.live.vo.MedalCateModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class TitleServiceImpl implements TitleService {

    @Autowired
    private DressConfigMapper dressConfigMapper;
    @Autowired
    private UserDressMapper userDressMapper;

    @Override
    public List<MedalModel> getTitleWearGroup(String userId, Integer limit) {
        // 查询用户正在佩戴的头衔（type=title）
        List<Integer> usingDressIds = userDressMapper.selectUsingDressIds(Long.valueOf(userId));
        if (usingDressIds.isEmpty()) return Collections.emptyList();
        List<DressConfig> titles = usingDressIds.stream()
                .map(dressConfigMapper::selectById)
                .filter(Objects::nonNull)
                .filter(dc -> "title".equals(dc.getType()))
                .collect(Collectors.toList());
        return titles.stream().limit(limit == null ? 10 : limit).map(title -> {
            MedalModel model = new MedalModel();
            model.setUid(userId);
            model.setMedalId(title.getId());
            model.setName(title.getName());
            model.setPic(title.getUrl());
            model.setWearStatus(1);
            return model;
        }).collect(Collectors.toList());
    }

    @Override
    public List<MedalModel> getTitleByUserId(String userId) {
        // 查询用户已拥有的所有头衔（type=title）
        List<Integer> ownedDressIds = userDressMapper.selectOwnedDressIds(Long.valueOf(userId));
        if (ownedDressIds.isEmpty()) return Collections.emptyList();
        List<DressConfig> titles = ownedDressIds.stream()
                .map(dressConfigMapper::selectById)
                .filter(Objects::nonNull)
                .filter(dc -> "title".equals(dc.getType()))
                .collect(Collectors.toList());
        return titles.stream().map(title -> {
            MedalModel model = new MedalModel();
            model.setUid(userId);
            model.setMedalId(title.getId());
            model.setName(title.getName());
            model.setPic(title.getUrl());
            model.setWearStatus(0);
            return model;
        }).collect(Collectors.toList());
    }

    @Override
    public MedalConfigModel getAllTitles(Integer visitor) {
        // 查询所有头衔（type=title）
        List<DressConfig> titles = dressConfigMapper.selectList(new QueryWrapper<DressConfig>().eq("type", "title").eq("status", 1));
        List<MedalModel> configList = titles.stream().map(title -> {
            MedalModel model = new MedalModel();
            model.setMedalId(title.getId());
            model.setName(title.getName());
            model.setPic(title.getUrl());
            return model;
        }).collect(Collectors.toList());
        // 分类（如有）
        Set<String> tabNames = titles.stream().map(DressConfig::getType).collect(Collectors.toSet());
        List<MedalCateModel> tabList = tabNames.stream().map(name -> {
            MedalCateModel tab = new MedalCateModel();
            tab.setId(name.hashCode());
            tab.setName(name);
            return tab;
        }).collect(Collectors.toList());
        MedalConfigModel config = new MedalConfigModel();
        config.setConfigList(configList);
        config.setTabList(tabList);
        config.setObtainNum(configList.size());
        return config;
    }

    @Transactional
    @Override
    public boolean wearTitleGroup(List<Integer> list) {
        if (list == null || list.isEmpty()) return false;
        String userId = "1"; // 实际应传参
        // 1. 取消所有佩戴
        LambdaUpdateWrapper<UserDress> clearWrapper = new LambdaUpdateWrapper<UserDress>()
                .eq(UserDress::getUserId, userId)
                .eq(UserDress::getStatus, 1)
                .eq(UserDress::getIsUsing, 1)
                .set(UserDress::getIsUsing, 0);
        userDressMapper.update(null, clearWrapper);
        // 2. 批量佩戴
        for (Integer dressId : list) {
            LambdaUpdateWrapper<UserDress> wearWrapper = new LambdaUpdateWrapper<UserDress>()
                    .eq(UserDress::getUserId, userId)
                    .eq(UserDress::getDressId, dressId)
                    .eq(UserDress::getStatus, 1)
                    .set(UserDress::getIsUsing, 1);
            userDressMapper.update(null, wearWrapper);
        }
        return true;
    }

    @Override
    public MedalConfigModel getTitlePageList(Integer tabId, Integer page, Integer visitor, Integer pageSize, Integer userState) {
        if (page == null) page = 1;
        if (pageSize == null) pageSize = 10;
        QueryWrapper<DressConfig> query = new QueryWrapper<DressConfig>().eq("type", "title").eq("status", 1);
        List<DressConfig> titles = dressConfigMapper.selectList(query);
        List<MedalModel> configList = titles.stream().skip((long) (page - 1) * pageSize).limit(pageSize).map(title -> {
            MedalModel model = new MedalModel();
            model.setMedalId(title.getId());
            model.setName(title.getName());
            model.setPic(title.getUrl());
            return model;
        }).collect(Collectors.toList());
        MedalConfigModel config = new MedalConfigModel();
        config.setConfigList(configList);
        config.setTabList(Collections.emptyList());
        config.setObtainNum(configList.size());
        return config;
    }
}