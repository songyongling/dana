package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.SystemMessage;
import com.dana.live.mapper.SystemMessageMapper;
import com.dana.live.service.SystemMessageService;
import com.dana.live.vo.ChatSysMsgVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class SystemMessageServiceImpl implements SystemMessageService {
    @Autowired
    private SystemMessageMapper systemMessageMapper;

    @Override
    public List<ChatSysMsgVO> getChatSysMsg(String tm) {
        QueryWrapper<SystemMessage> query = new QueryWrapper<>();
        if (tm != null && !tm.isEmpty()) {
            query.ge("tm", tm);
        }
        query.orderByAsc("tm");
        List<SystemMessage> list = systemMessageMapper.selectList(query);
        return list.stream().map(msg -> {
            ChatSysMsgVO vo = new ChatSysMsgVO();
            vo.setTm(msg.getTm());
            vo.setMsg(msg.getMsg());
            vo.setUid(msg.getUid());
            vo.setNickname(msg.getNickname());
            vo.setAvatar(msg.getAvatar());
            return vo;
        }).collect(Collectors.toList());
    }
}