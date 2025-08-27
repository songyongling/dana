package com.dana.live.service;

import com.dana.live.dto.UserPropDTO;

import java.util.List;

public interface UserHeadwearService {
    /**
     * 获取用户当前佩戴的头饰
     */
    List<UserPropDTO> getUserWearingHeadwear(String userId);
}