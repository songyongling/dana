package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.GiftExhibition;
import com.dana.live.entity.GiftExhibitionAward;

import java.util.List;

public interface GiftExhibitionService extends IService<GiftExhibition> {
    List<GiftExhibition> getActiveExhibitions();
    List<GiftExhibitionAward> getExhibitionAwards(Integer exhibitionId);
    GiftExhibitionAward receiveAward(Long userId, Integer exhibitionId, Integer awardId);
    void addGiftContribution(Long userId, Integer exhibitionId, Integer giftValue);
}
