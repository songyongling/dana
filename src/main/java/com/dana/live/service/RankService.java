package com.dana.live.service;

import com.dana.live.vo.RankListEntity;
import com.dana.live.vo.RankTop3Vo;
import com.dana.live.vo.UserInfoOfRank;

import java.util.List;

public interface RankService {
    RankListEntity getRankList(Integer rankType, Integer timeType, Integer pageSize, Integer pageNum);
    RankListEntity getGuardList(Integer timeType, Integer pageSize, Integer pageNum);
    Integer getRoomWealthOfDay(String roomId);

    RankTop3Vo getRankTop3();

    List<UserInfoOfRank> getWealthRankByDay(String rid, int limit);

    List<UserInfoOfRank> getWealthRankByWeek(String rid, int limit);

    List<UserInfoOfRank> getWealthRankByMonth(String rid, int limit);

    List<UserInfoOfRank> getCharmRankByDay(String rid, int limit);

    List<UserInfoOfRank> getCharmRankByWeek(String rid, int limit);

    List<UserInfoOfRank> getCharmRankByMonth(String rid, int limit);

    List<UserInfoOfRank> getRoomRankByDay(String rid, int limit);

    List<UserInfoOfRank> getRoomRankByWeek(String rid, int limit);

    List<UserInfoOfRank> getRoomRankByMonth(String rid, int limit);
}