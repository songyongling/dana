package com.dana.live.service;

import com.dana.live.request.SaveLogRequest;
import com.dana.live.vo.PopupEntity;
import com.dana.live.vo.TabRoomBannerListEntity;

import java.util.List;

public interface BannerService {

    List<PopupEntity> getPopupList(String rid);

    boolean saveLog(List<SaveLogRequest> params);

    List<TabRoomBannerListEntity> getHomeBanners();

    List<TabRoomBannerListEntity> getCommonBanners(String type);

    boolean reportAdd(String reason, String content, String dataId, String pic);
}