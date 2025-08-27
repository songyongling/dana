package com.dana.live.service;

import com.dana.live.vo.MedalConfigModel;
import com.dana.live.vo.MedalModel;

import java.util.List;

public interface TitleService {

    List<MedalModel> getTitleWearGroup(String userId, Integer limit);

    List<MedalModel> getTitleByUserId(String userId);

    MedalConfigModel getAllTitles(Integer visitor);

    boolean wearTitleGroup(List<Integer> list);

    MedalConfigModel getTitlePageList(Integer tabId, Integer page, Integer visitor, Integer pageSize, Integer userState);
}