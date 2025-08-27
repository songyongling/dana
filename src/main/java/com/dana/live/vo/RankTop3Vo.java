package com.dana.live.vo;

import lombok.Data;

import java.util.List;

@Data
public class RankTop3Vo {
    private List<UserInfoOfRank> room;
    private List<UserInfoOfRank> charm;
    private List<UserInfoOfRank> wealth;
}
