package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.RoomBackground;

import java.util.List;

public interface RoomBackgroundService extends IService<RoomBackground> {
    /**
     * 获取可用背景列表
     */
    List<RoomBackground> getAvailableBackgrounds();
}