package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.RoomTag;

import java.util.List;

public interface RoomTagService extends IService<RoomTag> {
    /**
     * 获取所有可用标签
     */
    List<RoomTag> getAvailableTags();
}