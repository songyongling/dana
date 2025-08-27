package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.dana.live.entity.DressConfig;
import com.dana.live.entity.UserDress;
import com.dana.live.mapper.DressConfigMapper;
import com.dana.live.mapper.UserDressMapper;
import com.dana.live.service.MedalService;
import com.dana.live.vo.MedalCateModel;
import com.dana.live.vo.MedalConfigModel;
import com.dana.live.vo.MedalModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Collections;
import java.util.List;
import java.util.Objects;
import java.util.Set;
import java.util.stream.Collectors;

@Service
public class MedalServiceImpl implements MedalService {
    @Autowired
    private DressConfigMapper dressConfigMapper;
    @Autowired
    private UserDressMapper userDressMapper;

    @Override
    public MedalModel getWearMedal(Long userId) {
        // 查询用户正在佩戴的勋章
        List<Integer> usingDressIds = userDressMapper.selectUsingDressIds(userId);
        if (usingDressIds.isEmpty()) return null;
        DressConfig medal = dressConfigMapper.selectById(usingDressIds.get(0));
        if (medal == null) return null;
        MedalModel model = new MedalModel();
        model.setUid(String.valueOf(userId));
        model.setMedalId(medal.getId());
        model.setName(medal.getName());
        model.setPic(medal.getUrl());
        model.setWearStatus(1);
        return model;
    }

    @Override
    public List<MedalModel> getByUserId(Long userId) {
        // 查询用户已拥有的所有勋章
        List<Integer> ownedDressIds = userDressMapper.selectOwnedDressIds(userId);
        if (ownedDressIds.isEmpty()) return Collections.emptyList();
        List<DressConfig> medals = ownedDressIds.stream().map(dressConfigMapper::selectById).filter(Objects::nonNull).collect(Collectors.toList());
        return medals.stream().map(medal -> {
            MedalModel model = new MedalModel();
            model.setUid(String.valueOf(userId));
            model.setMedalId(medal.getId());
            model.setName(medal.getName());
            model.setPic(medal.getUrl());
            model.setWearStatus(0);
            return model;
        }).collect(Collectors.toList());
    }

    @Override
    public MedalConfigModel getAll() {
        // 查询所有勋章
        List<DressConfig> medals = dressConfigMapper.selectList(new QueryWrapper<DressConfig>().eq("type", "medal").eq("status", 1));
        List<MedalModel> configList = medals.stream().map(medal -> {
            MedalModel model = new MedalModel();
            model.setMedalId(medal.getId());
            model.setName(medal.getName());
            model.setPic(medal.getUrl());
            return model;
        }).collect(Collectors.toList());
        // 查询所有勋章分类（假设用type分组，实际可根据业务调整）
        Set<String> tabNames = medals.stream().map(DressConfig::getType).collect(Collectors.toSet());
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
    public boolean wearMedalGroup(List<Integer> list) {
        if (list == null || list.isEmpty()) return false;
        String userId = "1";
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
    public MedalConfigModel getMedalPageList(Integer tabId, Integer page, Integer visitor, Integer pageSize, Integer userState) {
        // 分页查询勋章
        if (page == null) page = 1;
        if (pageSize == null) pageSize = 10;
        QueryWrapper<DressConfig> query = new QueryWrapper<DressConfig>().eq("type", "medal").eq("status", 1);
        // tabId可用于扩展分类过滤
        List<DressConfig> medals = dressConfigMapper.selectList(query);
        List<MedalModel> configList = medals.stream().skip((long) (page - 1) * pageSize).limit(pageSize).map(medal -> {
            MedalModel model = new MedalModel();
            model.setMedalId(medal.getId());
            model.setName(medal.getName());
            model.setPic(medal.getUrl());
            return model;
        }).collect(Collectors.toList());
        MedalConfigModel config = new MedalConfigModel();
        config.setConfigList(configList);
        config.setTabList(Collections.emptyList());
        config.setObtainNum(configList.size());
        return config;
    }

    @Override
    public List<MedalCateModel> getMedalTabList() {
        // 查询所有勋章分类（假设用type分组，实际可根据业务调整）
        List<DressConfig> medals = dressConfigMapper.selectList(new QueryWrapper<DressConfig>().eq("type", "medal").eq("status", 1));
        Set<String> tabNames = medals.stream().map(DressConfig::getType).collect(Collectors.toSet());
        return tabNames.stream().map(name -> {
            MedalCateModel tab = new MedalCateModel();
            tab.setId(name.hashCode());
            tab.setName(name);
            return tab;
        }).collect(Collectors.toList());
    }
} 