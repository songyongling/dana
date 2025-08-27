package com.dana.live.service;

import com.dana.live.vo.MedalCateModel;
import com.dana.live.vo.MedalConfigModel;
import com.dana.live.vo.MedalModel;

import java.util.List;

public interface MedalService {
    MedalModel getWearMedal(Long userId);
    List<MedalModel> getByUserId(Long userId);
    MedalConfigModel getAll();

    boolean wearMedalGroup(List<Integer> list);

    MedalConfigModel getMedalPageList(Integer tabId, Integer page, Integer visitor, Integer pageSize, Integer userState);

    List<MedalCateModel> getMedalTabList();
}