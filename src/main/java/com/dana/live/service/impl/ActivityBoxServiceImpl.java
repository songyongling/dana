package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.ActivityBox;
import com.dana.live.entity.ActivityBoxReward;
import com.dana.live.entity.Room;
import com.dana.live.entity.RoomActivityBox;
import com.dana.live.mapper.ActivityBoxMapper;
import com.dana.live.mapper.ActivityBoxRewardMapper;
import com.dana.live.mapper.RoomActivityBoxMapper;
import com.dana.live.mapper.RoomMapper;
import com.dana.live.service.ActivityBoxService;
import com.dana.live.vo.ActivityBoxModel;
import com.dana.live.vo.ActivityBoxRewardModel;
import org.jetbrains.annotations.Nullable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ActivityBoxServiceImpl implements ActivityBoxService {
    @Autowired
    private ActivityBoxMapper activityBoxMapper;
    @Autowired
    private ActivityBoxRewardMapper activityBoxRewardMapper;
    @Autowired
    private RoomActivityBoxMapper roomActivityBoxMapper;
    @Autowired
    private RoomMapper roomMapper;

    @Override
    public List<ActivityBoxRewardModel> getReward(String rid, int lv, int time) {
        // 1. 查询房间对应的宝箱
        Room room = roomMapper.getByUserId(Long.valueOf(rid));
        List<RoomActivityBox> relations = roomActivityBoxMapper.selectList(
                new QueryWrapper<RoomActivityBox>().eq("room_id", room.getId())
        );
        if (relations.isEmpty()) {
            return java.util.Collections.emptyList();
        }
        List<ActivityBoxRewardModel> rewardModels = new java.util.ArrayList<>();
        for (RoomActivityBox relation : relations) {
            Integer boxId = relation.getBoxId();

            // 2. 查询每个宝箱的奖励列表（可根据 lv、time 做进一步筛选）
            List<ActivityBoxReward> rewards = activityBoxRewardMapper.selectList(
                    new QueryWrapper<ActivityBoxReward>().eq("box_id", boxId)
                    // .eq("lv", lv) // 如果奖励表有等级字段可加上
                    // .eq("time", time) // 如果奖励表有时间字段可加上
            );

            // 3. 转换为 Model 并合并到总列表
            for (ActivityBoxReward reward : rewards) {
                ActivityBoxRewardModel rewardModel = new ActivityBoxRewardModel();
                rewardModel.setId(reward.getId());
                rewardModel.setType(reward.getType());
                rewardModel.setGiftId(reward.getGiftId());
                rewardModel.setNumOrDay(reward.getNumOrDay());
                rewardModel.setWorth(reward.getWorth());
                rewardModel.setName(reward.getName());
                rewardModel.setResources(reward.getResources());
                rewardModel.setBoxType(reward.getBoxType());
                // 其他字段可根据需要补充
                rewardModels.add(rewardModel);
            }
        }
        return rewardModels;
    }

    @Override
    public ActivityBoxModel getNow(String ruid) {
        return getActivityBoxModel(ruid);
    }

    @Override
    public ActivityBoxModel getDetail(String ruid, int lv, int time) {
        return getActivityBoxModel(ruid);
    }

    @Nullable
    private ActivityBoxModel getActivityBoxModel(String ruid) {
        Room room = roomMapper.getByUserId(Long.valueOf(ruid));
        List<RoomActivityBox> relations = roomActivityBoxMapper.selectList(
                new QueryWrapper<RoomActivityBox>().eq("room_id", room.getId())
        );
        if (relations.isEmpty()) return null;
        Integer boxId = relations.get(0).getBoxId();
        ActivityBox box = activityBoxMapper.selectById(boxId);
        return box == null ? null : toModel(box);
    }

    @Override
    public ActivityBoxModel getLastOpen(String ruid) {
        return getActivityBoxModel(ruid);
    }

    @Override
    public List<ActivityBoxModel> getConfig() {
        List<ActivityBox> boxList = activityBoxMapper.selectList(new QueryWrapper<>());
        List<ActivityBoxModel> result = new java.util.ArrayList<>();
        for (ActivityBox box : boxList) {
            result.add(toModel(box));
        }
        return result;
    }

    public List<ActivityBoxModel> getBoxesByRoomId(String roomId) {
        List<RoomActivityBox> relations = roomActivityBoxMapper.selectList(
                new QueryWrapper<RoomActivityBox>().eq("room_id", roomId)
        );
        List<ActivityBoxModel> result = new java.util.ArrayList<>();
        for (RoomActivityBox rel : relations) {
            ActivityBox box = activityBoxMapper.selectById(rel.getBoxId());
            if (box != null) {
                result.add(toModel(box));
            }
        }
        return result;
    }

    public ActivityBoxModel getBoxDetailByRoom(String roomId, Integer boxId) {
        RoomActivityBox rel = roomActivityBoxMapper.selectOne(
                new QueryWrapper<RoomActivityBox>().eq("room_id", roomId).eq("box_id", boxId)
        );
        if (rel == null) return null;
        ActivityBox box = activityBoxMapper.selectById(boxId);
        return box == null ? null : toModel(box);
    }

    public boolean addBoxToRoom(String roomId, Integer boxId) {
        RoomActivityBox exists = roomActivityBoxMapper.selectOne(
                new QueryWrapper<RoomActivityBox>().eq("room_id", roomId).eq("box_id", boxId)
        );
        if (exists != null) return false; // 已存在
        RoomActivityBox rel = new RoomActivityBox();
        rel.setRoomId(roomId);
        rel.setBoxId(boxId);
        rel.setCreateTime(new java.util.Date());
        roomActivityBoxMapper.insert(rel);
        return true;
    }

    public boolean removeBoxFromRoom(String roomId, Integer boxId) {
        int deleted = roomActivityBoxMapper.delete(
                new QueryWrapper<RoomActivityBox>().eq("room_id", roomId).eq("box_id", boxId)
        );
        return deleted > 0;
    }

    private ActivityBoxModel toModel(ActivityBox box) {
        ActivityBoxModel model = new ActivityBoxModel();
        model.setId(box.getId());
        model.setName(box.getName());
        model.setAvatar(box.getAvatar());
        model.setOpenUrl(box.getOpenUrl());
        model.setCloseUrl(box.getCloseUrl());
        model.setSmallOpenUrl(box.getSmallOpenUrl());
        model.setSmallCloseUrl(box.getSmallCloseUrl());
        model.setSort(box.getSort());
        model.setCreateTime(box.getCreateTime() == null ? null : (int) (box.getCreateTime().getTime() / 1000));
        model.setUpdateTime(box.getUpdateTime() == null ? null : (int) (box.getUpdateTime().getTime() / 1000));
        model.setTotalExp(box.getTotalExp());
        model.setTime(null);
        model.setLv(null);
        model.setNowLv(null);
        model.setNextLv(null);
        model.setExp(null);
        model.setNowExp(null);
        model.setOpUid(null);
        // 查询奖励
        List<ActivityBoxReward> rewards = activityBoxRewardMapper.selectList(new QueryWrapper<ActivityBoxReward>().eq("box_id", box.getId()));
        List<ActivityBoxRewardModel> rewardModels = new java.util.ArrayList<>();
        for (ActivityBoxReward reward : rewards) {
            ActivityBoxRewardModel rewardModel = new ActivityBoxRewardModel();
            rewardModel.setId(reward.getId());
            rewardModel.setType(reward.getType());
            rewardModel.setGiftId(reward.getGiftId());
            rewardModel.setNumOrDay(reward.getNumOrDay());
            rewardModel.setWorth(reward.getWorth());
            rewardModel.setName(reward.getName());
            rewardModel.setResources(reward.getResources());
            rewardModel.setBoxType(reward.getBoxType());
            rewardModels.add(rewardModel);
        }
        model.setRewardList(rewardModels);
        return model;
    }
}
