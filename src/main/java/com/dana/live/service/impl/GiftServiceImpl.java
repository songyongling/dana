package com.dana.live.service.impl;

import cn.hutool.core.util.IdUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.dto.CategoryDTO;
import com.dana.live.dto.GiftDTO;
import com.dana.live.dto.MultiSendGiftDTO;
import com.dana.live.entity.Gift;
import com.dana.live.entity.GiftRecord;
import com.dana.live.entity.UserWallet;
import com.dana.live.mapper.GiftMapper;
import com.dana.live.mapper.GiftRecordMapper;
import com.dana.live.mapper.UserWalletMapper;
import com.dana.live.service.GiftService;
import com.dana.live.service.MessageService;
import com.dana.live.vo.GiftSendResultVO;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Slf4j
public class GiftServiceImpl implements GiftService {
    @Autowired
    private UserWalletMapper walletMapper;
    @Autowired
    private GiftMapper giftMapper;
    @Autowired
    private GiftRecordMapper recordMapper;
    @Autowired
    private MessageService messageService; // 消息服务

    @Override
    public List<GiftDTO> getGiftConfigs() {
        List<Gift> gifts = giftMapper.selectList(null);
        return gifts.stream().map(gift -> {
            GiftDTO dto = new GiftDTO();
            dto.setId(gift.getId() != null ? gift.getId().toString() : null);
            dto.setCid(gift.getCategoryId() != null ? gift.getCategoryId().toString() : null);
            dto.setTitle(gift.getName());
            dto.setType(gift.getType() != null ? gift.getType().toString() : null);
            dto.setPrice(gift.getPrice() != null ? gift.getPrice().toString() : null);
            dto.setIsShow(gift.getStatus());
            dto.setSort(gift.getSort());
            // pic1x
            GiftDTO.PicDTO pic1x = new GiftDTO.PicDTO();
            pic1x.setUrl(gift.getPic1xUrl());
            pic1x.setWidth(gift.getPic1xWidth());
            pic1x.setHeight(gift.getPic1xHeight());
            dto.setPic1x(pic1x);
            // pic2x
            GiftDTO.PicDTO pic2x = new GiftDTO.PicDTO();
            pic2x.setUrl(gift.getPic2xUrl());
            pic2x.setWidth(gift.getPic2xWidth());
            pic2x.setHeight(gift.getPic2xHeight());
            dto.setPic2x(pic2x);
            dto.setAnimation(gift.getAnimation());
            if (gift.getSmallIcon() != null) {
                try {
                    List<String> smallIconList = new ObjectMapper().readValue(gift.getSmallIcon(), new TypeReference<List<String>>() {});
                    dto.setSmallIcon(smallIconList);
                } catch (Exception e) {
                    dto.setSmallIcon(Collections.emptyList());
                }
            } else {
                dto.setSmallIcon(Collections.emptyList());
            }
            dto.setLabelImg(gift.getLabelImg());
            dto.setLabelH5Url(gift.getLabelH5Url());
            dto.setCombo(gift.getCombo());
            dto.setWeekGift(gift.getWeekGift());
            dto.setGiftOpenNobleLevel(gift.getGiftOpenNobleLevel());
            dto.setGiftOpenLevel(gift.getGiftOpenLevel());
            dto.setGiftStartTime(gift.getGiftStartTime());
            dto.setGiftEndTime(gift.getGiftEndTime());
            dto.setTotal(gift.getTotal());
            return dto;
        }).collect(Collectors.toList());
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public GiftSendResultVO multiSendGift(String senderId, MultiSendGiftDTO request) {
        // 1. 获取礼物信息
        Gift gift = giftMapper.selectById(request.getGiftId());
        if (gift == null || gift.getStatus() != 1) {
            throw new BusinessException(ErrorCode.GIFT_NOT_FOUND, "礼物不存在或已下架");
        }

        // 2. 计算总消耗
        long totalCost = gift.getPrice() * request.getCount();

        // 3. 获取发送者钱包
        UserWallet senderWallet = walletMapper.selectOne(
                new QueryWrapper<UserWallet>().eq("userId", senderId)
        );

        if (senderWallet == null || senderWallet.getGold() < totalCost) {
            throw new BusinessException(ErrorCode.INSUFFICIENT_BALANCE, "金币余额不足");
        }

        // 4. 扣减发送者金币（使用CAS保证并发安全）
        LambdaUpdateWrapper<UserWallet> updateWrapper = new LambdaUpdateWrapper<UserWallet>()
                .eq(UserWallet::getUserId, senderId)
                .eq(UserWallet::getGold, senderWallet.getGold())
                .setSql("gold = gold - " + totalCost)
                .set(UserWallet::getUpdateTime, new Date());

        int rows = walletMapper.update(null, updateWrapper);
        if (rows == 0) {
            throw new BusinessException(ErrorCode.CONCURRENCY_CONFLICT, "操作冲突，请重试");
        }

        // 5. 记录送礼记录并分发礼物
        List<String> successReceivers = new ArrayList<>();
        List<String> failedReceivers = new ArrayList<>();

        for (String receiverId : request.getReceiverIds()) {
            try {
                // 记录送礼记录
                recordGiftSend(senderId, receiverId, request.getGiftId(), request.getCount(), totalCost);

                // 增加接收者礼物数量
                addGiftToReceiver(receiverId, request.getGiftId(), request.getCount());

                // 发送通知消息
                messageService.sendGiftMessage(senderId, receiverId, request.getGiftId(), request.getCount());

                successReceivers.add(receiverId);
            } catch (Exception e) {
                log.error("给用户[{}]送礼失败", receiverId, e);
                failedReceivers.add(receiverId);
            }
        }

        // 6. 返回结果
        GiftSendResultVO result = new GiftSendResultVO();
        result.setSenderId(senderId);
        result.setGiftId(request.getGiftId());
        result.setCount(request.getCount());
        result.setTotalCost(totalCost);
        result.setSuccessReceivers(successReceivers);
        result.setFailedReceivers(failedReceivers);

        return result;
    }

    @Override
    public Gift getGiftInfo(String giftId) {
        return giftMapper.selectById(giftId);
    }

    @Override
    public List<CategoryDTO> getGiftCategories() {
        List<Gift> categories = giftMapper.selectList(null);
        List<CategoryDTO> result = new ArrayList<>();
        for (Gift category : categories) {
            CategoryDTO dto = new CategoryDTO();
            dto.setId(category.getId().toString());
            dto.setName(category.getName());
            result.add(dto);
        }
        return result;
    }

    // 记录送礼记录
    private void recordGiftSend(String senderId, String receiverId, String giftId, int count, long totalCost) {
        GiftRecord record = new GiftRecord();
        record.setId(IdUtil.fastSimpleUUID());
        record.setSenderId(senderId);
        record.setReceiverId(receiverId);
        record.setGiftId(giftId);
        record.setCount(count);
        record.setTotalCost(totalCost);
        record.setCreateTime(new Date());

        recordMapper.insert(record);
    }

    // 增加接收者礼物数量
    private void addGiftToReceiver(String receiverId, String giftId, int count) {
        // 实际业务中可能有用户礼物背包表，此处简化处理
        // user_gift_bag表：userId, giftId, count, updateTime
    }
}
