package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.Banner;
import com.dana.live.entity.BannerReportLog;
import com.dana.live.entity.Popup;
import com.dana.live.mapper.BannerMapper;
import com.dana.live.mapper.BannerReportLogMapper;
import com.dana.live.mapper.PopupMapper;
import com.dana.live.request.SaveLogRequest;
import com.dana.live.service.BannerService;
import com.dana.live.utils.DateUtils;
import com.dana.live.vo.PopupEntity;
import com.dana.live.vo.TabRoomBannerListEntity;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class BannerServiceImpl implements BannerService {
    @Autowired
    private BannerMapper bannerMapper;
    @Autowired
    private PopupMapper popupMapper;
    @Autowired
    private BannerReportLogMapper bannerReportLogMapper;

    @Override
    public List<PopupEntity> getPopupList(String rid) {
        QueryWrapper<Popup> query = new QueryWrapper<>();
        query.eq("room_id", rid).eq("status", 1).orderByAsc("sort");
        List<Popup> popups = popupMapper.selectList(query);
        return popups.stream().map(p -> {
            PopupEntity vo = new PopupEntity();
            vo.setId(String.valueOf(p.getId()));
            vo.setTitle(p.getContent());
            vo.setIdentify(p.getType());
            // platform 字段处理
            if (p.getPlatform() != null && !p.getPlatform().isEmpty()) {
                vo.setPlatform(java.util.Arrays.asList(p.getPlatform().split(",")));
            } else {
                vo.setPlatform(java.util.Collections.emptyList());
            }
            // packages 字段处理
            if (p.getPackages() != null && !p.getPackages().isEmpty()) {
                vo.setPackages(java.util.Arrays.asList(p.getPackages().split(",")));
            } else {
                vo.setPackages(java.util.Collections.emptyList());
            }
            vo.setPosition(p.getPosition());
            vo.setPic(p.getImageUrl());
            vo.setPicW(p.getPicW());
            vo.setPicH(p.getPicH());
            vo.setUrl(p.getLinkUrl());
            vo.setPopupType(p.getType());
            vo.setChannel(p.getChannel());
            return vo;
        }).collect(Collectors.toList());
    }

    @Override
    public boolean saveLog(List<SaveLogRequest> params) {
        params.forEach(param -> {
            BannerReportLog log = new BannerReportLog();
            log.setUserId(Long.valueOf(param.getUid()));
            log.setAction(param.getEvent());
            log.setCreateTime(DateUtils.formatDateTime(param.getTime()));
            log.setContent(param.getExtra());
            bannerReportLogMapper.insert(log);
        });
        return true;
    }

    @Override
    public List<TabRoomBannerListEntity> getHomeBanners() {
        QueryWrapper<Banner> query = new QueryWrapper<>();
        query.eq("status", 1).orderByAsc("sort");
        List<Banner> banners = bannerMapper.selectList(query);
        return banners.stream().map(this::toTabRoomBannerListEntity).collect(Collectors.toList());
    }

    @Override
    public List<TabRoomBannerListEntity> getCommonBanners(String type) {
        QueryWrapper<Banner> query = new QueryWrapper<>();
        query.eq("type", type).eq("status", 1).orderByAsc("sort");
        List<Banner> banners = bannerMapper.selectList(query);
        return banners.stream().map(this::toTabRoomBannerListEntity).collect(Collectors.toList());
    }

    @Override
    public boolean reportAdd(String reason, String content, String dataId, String pic) {
        BannerReportLog log = new BannerReportLog();
        log.setUserId(Long.valueOf(dataId)); // 被举报对象ID
        log.setAction(reason);  // 举报原因
        log.setContent(content); // 补充描述
        log.setPicUrl(pic);        // 举报图片
        log.setCreateTime(new Date());
        return bannerReportLogMapper.insert(log) > 0;
    }

    private TabRoomBannerListEntity toTabRoomBannerListEntity(Banner banner) {
        TabRoomBannerListEntity vo = new TabRoomBannerListEntity();
        vo.setId(banner.getId());
        vo.setType(1); // 可根据业务调整
        vo.setPosition(1); // 可根据业务调整
        vo.setStartTm(0);
        vo.setEndTm(0);
        com.dana.live.vo.BodyEntity body = new com.dana.live.vo.BodyEntity();
        body.setBanner(banner.getImageUrl());
        body.setH5url(banner.getLinkUrl());
        body.setTitle(banner.getTitle());
        body.setSkipUrl(banner.getLinkUrl());
        body.setSkipType(banner.getType());
        vo.setBodyMap(body);
        return vo;
    }
}