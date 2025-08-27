package com.dana.live.service;

import com.dana.live.vo.ActivityBoxModel;
import com.dana.live.vo.ActivityBoxRewardModel;

import java.util.List;

public interface ActivityBoxService {
    List<ActivityBoxRewardModel> getReward(String rid, int lv, int time);

    ActivityBoxModel getNow(String rid);

    ActivityBoxModel getDetail(String rid, int lv, int time);

    ActivityBoxModel getLastOpen(String ruid);

    List<ActivityBoxModel> getConfig();
}
