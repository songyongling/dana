package com.dana.live.service;

import com.dana.live.vo.ChatSysMsgVO;

import java.util.List;

public interface SystemMessageService {

    List<ChatSysMsgVO> getChatSysMsg(String tm);
}