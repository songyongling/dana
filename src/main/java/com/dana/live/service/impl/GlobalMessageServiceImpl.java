package com.dana.live.service.impl;

import com.dana.live.service.GlobalMessageService;
import com.dana.live.vo.RoomGlobalMsgEntity;
import org.springframework.stereotype.Service;
import com.dana.live.entity.GlobalMessage;
import com.dana.live.mapper.GlobalMessageMapper;
import org.springframework.beans.factory.annotation.Autowired;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.vo.GlobalMsgList;

@Service
public class GlobalMessageServiceImpl implements GlobalMessageService {

    @Autowired
    private GlobalMessageMapper globalMessageMapper;

    @Override
    public RoomGlobalMsgEntity getGlobalMsgList(String seconds, String replace) {
        // 查询最近N秒内的全局消息
        QueryWrapper<GlobalMessage> wrapper = new QueryWrapper<>();
        if (seconds != null) {
            try {
                int sec = Integer.parseInt(seconds);
                java.util.Date from = new java.util.Date(System.currentTimeMillis() - sec * 1000L);
                wrapper.ge("create_time", from);
            } catch (Exception ignored) {}
        }
        wrapper.orderByDesc("create_time");
        java.util.List<GlobalMessage> list = globalMessageMapper.selectList(wrapper);
        java.util.List<GlobalMsgList> msgList = new java.util.ArrayList<>();
        GlobalMsgList headline = null;
        for (GlobalMessage msg : list) {
            GlobalMsgList vo = new GlobalMsgList();
            vo.setMsg(msg.getMsg());
            vo.setHeadlineId(msg.getHeadlineId());
            vo.setCoin(msg.getCoin());
            vo.setUid(msg.getUid());
            vo.setCoinrank(msg.getCoinrank());
            vo.setNickname(msg.getNickname());
            vo.setAvatar(msg.getAvatar());
            vo.setCountdown(msg.getCountdown());
            vo.setLiveUid(msg.getLiveUid());
            vo.setTm(msg.getTm());
            if (msg.getIsHeadline() != null && msg.getIsHeadline() == 1 && headline == null) {
                headline = vo;
            } else {
                msgList.add(vo);
            }
        }
        RoomGlobalMsgEntity entity = new RoomGlobalMsgEntity();
        entity.setReplace(replace);
        entity.setMsgList(msgList);
        entity.setHeadline(headline);
        return entity;
    }
}