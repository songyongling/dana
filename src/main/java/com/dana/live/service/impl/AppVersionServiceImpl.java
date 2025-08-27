package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.dana.live.dto.AppVersionDTO;
import com.dana.live.entity.AppVersion;
import com.dana.live.mapper.AppVersionMapper;
import com.dana.live.service.AppVersionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class AppVersionServiceImpl implements AppVersionService {

    @Autowired
    private AppVersionMapper appVersionMapper;

    @Override
    public AppVersionDTO getLatestVersion(String version, String channel) {
        int appType = -1;
        if ("Android".equalsIgnoreCase(channel)) {
            appType = 1;
        } else if ("IOS".equalsIgnoreCase(channel)) {
            appType = 2;
        } else if ("All".equalsIgnoreCase(channel)) {
            appType = 3;
        }
        LambdaQueryWrapper<AppVersion> query = new LambdaQueryWrapper<>();
        query.eq(AppVersion::getAppType, appType)
             .eq(AppVersion::getStatus, 1)
             .orderByDesc(AppVersion::getVersionCode)
             .last("limit 1");
        AppVersion latest = appVersionMapper.selectOne(query);
        if (latest == null) return null;
        AppVersionDTO dto = new AppVersionDTO();
        dto.setVer(latest.getVersionName());
        dto.setPublishStatus(latest.getStatus().toString());
        dto.setBody(latest.getUpdateContent());
        dto.setUrl(latest.getDownloadUrl());
        dto.setChannel(channel);
        return dto;
    }

    @Override
    public AppVersion getLatestVersion() {
        LambdaQueryWrapper<AppVersion> query = new LambdaQueryWrapper<>();
        query.eq(AppVersion::getStatus, 1)
             .orderByDesc(AppVersion::getVersionCode)
             .last("limit 1");
        return appVersionMapper.selectOne(query);
    }
}
