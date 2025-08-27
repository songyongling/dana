package com.dana.live.vo;

import lombok.Data;

import java.util.List;

@Data
public class ContractListVO {
    private List<OppositeListVO> oppositeLists; // 对方用户列表
    private UserInfoVO userInfo;               // 用户信息
    private String unbindCoin;                 // 解绑消耗金币
    private String maxSeat;                    // 最大座位数
    private String bindNum;                    // 已绑定数量
    private String relationshipDesc;           // 关系描述
    private String lockNum;                    // 锁定数量
}
