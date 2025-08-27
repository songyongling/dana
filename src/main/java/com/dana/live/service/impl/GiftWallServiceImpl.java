package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.Gift;
import com.dana.live.entity.UserGiftStock;
import com.dana.live.entity.UserWallet;
import com.dana.live.mapper.GiftMapper;
import com.dana.live.mapper.UserGiftStockMapper;
import com.dana.live.mapper.UserWalletMapper;
import com.dana.live.service.GiftWallService;
import com.dana.live.utils.UserUtils;
import com.dana.live.vo.GiftStockModel;
import com.dana.live.vo.GiftVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class GiftWallServiceImpl implements GiftWallService {
    @Autowired
    private GiftMapper giftMapper;
    @Autowired
    private UserGiftStockMapper userGiftStockMapper;
    @Autowired
    private UserWalletMapper userWalletMapper;

    @Override
    public GiftStockModel getGiftWallByUserId() {
        // 1. 获取当前登录用户ID
        Long userId = UserUtils.getCurrentUserId();

        // 2. 查询用户礼物库存
        List<UserGiftStock> stockList = userGiftStockMapper.selectList(
                new QueryWrapper<UserGiftStock>().eq("user_id", userId)
        );

        List<GiftVO> result = new java.util.ArrayList<>();
        for (UserGiftStock stock : stockList) {
            Gift gift = giftMapper.selectById(stock.getGiftId());
            if (gift == null) continue;
            GiftVO vo = new GiftVO();
            vo.setId(gift.getId());
            vo.setCid(gift.getCategoryId());
            vo.setTitle(gift.getName());
            vo.setDescription(gift.getDescription());
            vo.setType(gift.getType());
            vo.setPrice(gift.getPrice().intValue());
            vo.setIsShow(gift.getStatus());
            vo.setStatus(gift.getStatus());
            vo.setSort(gift.getSort());
            vo.setSpic(gift.getIcon());
            vo.setPic1x(new GiftVO.Pic(gift.getPic1xUrl(), gift.getPic1xWidth(), gift.getPic1xHeight()));
            vo.setPic2x(new GiftVO.Pic(gift.getPic2xUrl(), gift.getPic2xWidth(), gift.getPic2xHeight()));
            vo.setRoom(null);
            vo.setAnimation(gift.getAnimation());
            vo.setLabel(null);
            vo.setIntro(null);
            vo.setIntroUrl(null);
            vo.setNumOptions(null);
            vo.setCreatedAt(stock.getCreatedAt());
            vo.setUpdatedAt(stock.getUpdatedAt());
            vo.setAnimationExtra(null);
            vo.setAnimationExtraDto(null);
            vo.setTotal(stock.getTotal());
            vo.setHasDays(stock.getHasDays());
            result.add(vo);
        }
        UserWallet wallet = userWalletMapper.selectByUserId(userId);
        GiftStockModel model = new GiftStockModel();
        model.setGiftList(result);
        model.setDiamondNum(wallet != null ? wallet.getDiamond().intValue() : 0);
        return model;
    }
}