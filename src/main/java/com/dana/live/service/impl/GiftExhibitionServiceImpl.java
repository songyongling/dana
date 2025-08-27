package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.dana.live.entity.GiftExhibition;
import com.dana.live.entity.GiftExhibitionAward;
import com.dana.live.entity.UserExhibitionAward;
import com.dana.live.entity.UserExhibitionContribution;
import com.dana.live.mapper.GiftExhibitionAwardMapper;
import com.dana.live.mapper.GiftExhibitionMapper;
import com.dana.live.mapper.UserExhibitionAwardMapper;
import com.dana.live.mapper.UserExhibitionContributionMapper;
import com.dana.live.service.GiftExhibitionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
public class GiftExhibitionServiceImpl extends ServiceImpl<GiftExhibitionMapper, GiftExhibition> implements GiftExhibitionService {

    @Autowired
    private GiftExhibitionAwardMapper awardMapper;

    @Autowired
    private UserExhibitionContributionMapper contributionMapper;

    @Autowired
    private UserExhibitionAwardMapper userAwardMapper;

    @Override
    public List<GiftExhibition> getActiveExhibitions() {
        return baseMapper.selectActiveExhibitions();
    }

    @Override
    public List<GiftExhibitionAward> getExhibitionAwards(Integer exhibitionId) {
        return awardMapper.selectByExhibitionId(exhibitionId);
    }

    @Override
    @Transactional
    public GiftExhibitionAward receiveAward(Long userId, Integer exhibitionId, Integer awardId) {
        // 检查用户贡献是否达到门槛
        UserExhibitionContribution contribution = contributionMapper.selectOne(
                new QueryWrapper<UserExhibitionContribution>()
                        .eq("user_id", userId)
                        .eq("exhibition_id", exhibitionId)
        );

        if (contribution == null) {
            return null;
        }

        GiftExhibitionAward award = awardMapper.selectById(awardId);
        if (award == null || contribution.getTotalValue() < award.getThreshold()) {
            return null;
        }

        // 检查是否已领取
        UserExhibitionAward userAward = userAwardMapper.selectOne(
                new QueryWrapper<UserExhibitionAward>()
                        .eq("user_id", userId)
                        .eq("exhibition_id", exhibitionId)
                        .eq("award_id", awardId)
        );

        if (userAward != null && userAward.getIsReceived() == 1) {
            return null;
        }

        if (userAward == null) {
            userAward = new UserExhibitionAward();
            userAward.setUserId(userId);
            userAward.setExhibitionId(exhibitionId);
            userAward.setAwardId(awardId);
            userAward.setIsReceived(1);
            userAward.setReceiveTime(new Date());
            userAwardMapper.insert(userAward);
        } else {
            userAward.setIsReceived(1);
            userAward.setReceiveTime(new Date());
            userAwardMapper.updateById(userAward);
        }

        // TODO: 发放奖励逻辑

        return award;
    }

    @Override
    @Transactional
    public void addGiftContribution(Long userId, Integer exhibitionId, Integer giftValue) {
        UserExhibitionContribution contribution = contributionMapper.selectOne(
                new QueryWrapper<UserExhibitionContribution>()
                        .eq("user_id", userId)
                        .eq("exhibition_id", exhibitionId)
        );

        if (contribution == null) {
            contribution = new UserExhibitionContribution();
            contribution.setUserId(userId);
            contribution.setExhibitionId(exhibitionId);
            contribution.setTotalValue(giftValue);
            contribution.setLastUpdateTime(new Date());
            contributionMapper.insert(contribution);
        } else {
            contribution.setTotalValue(contribution.getTotalValue() + giftValue);
            contribution.setLastUpdateTime(new Date());
            contributionMapper.updateById(contribution);
        }
    }
}
