package com.dana.live.service;

import com.dana.live.dto.CategoryDTO;
import com.dana.live.dto.GiftDTO;
import com.dana.live.dto.MultiSendGiftDTO;
import com.dana.live.entity.Gift;
import com.dana.live.vo.GiftSendResultVO;

import java.util.List;

public interface GiftService {
    List<GiftDTO> getGiftConfigs();

    GiftSendResultVO multiSendGift(String userId, MultiSendGiftDTO request);

    Gift getGiftInfo(String giftId);

    List<CategoryDTO> getGiftCategories();
}
