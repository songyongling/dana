package com.dana.live.service;

import com.dana.live.vo.RoomGlobalMsgEntity;

public interface GlobalMessageService {

    RoomGlobalMsgEntity getGlobalMsgList(String seconds, String replace);
}