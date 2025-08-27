package com.dana.live.vo;

import lombok.Data;

import java.util.List;

@Data
public class RoomInfoVO {
    private String uid;                // 房主ID
    private String rid;                // 房间ID
    private String nickname;           // 房主昵称
    private String avatar;             // 房主头像
    private String role;               // 房主角色
    private Integer check;             // 审核状态
    private Long coinall;              // 总金币
    private String coinrank;           // 财富等级
    private String beautyUid;          // 美颜账号
    private String birthday;           // 生日
    private Integer age;               // 年龄
    private Integer sex;               // 性别
    private String headImg;            // 头像
    private String constellation;      // 星座
    private String desc;               // 签名
    private Long coin;                 // 金币
    private Double diamond;            // 钻石
    private Integer wealthLevel;       // 财富等级
    private Long wealthThisLevelNum;   // 当前等级财富值
    private Long wealthNextLevelNum;   // 下一级财富值
    private Long wealthThisLevelStartNum; // 当前等级起始值
    private Integer charmLevel;        // 魅力等级
    private Integer nobleLevel;        // 贵族等级
    private String nobleLevelName;     // 贵族等级名
    private Integer mysteryMan;        // 神秘人
    private Integer listStealth;       // 隐身
    private Integer fansNum;           // 粉丝数
    private Integer followNum;         // 关注数
    private Integer visitorNum;        // 访客数
    private String userUsedAvatarFrame;    // 头像框
    private String userUsedBubbledFrame;   // 气泡框
    private String userUsedCarFrame;       // 座驾
    private String userUsedApproveBarFrame;// 认证条
    private String userUsedSoundWaveFrame; // 音浪框
    private String userUsedTagFrame;       // 标签框
    private String userUsedDesignationFrame;// 称号框
    private String avatarFrameDressConfigId;
    private String bubbleDressConfigId;
    private String carDressConfigId;
    private String approveBarDressConfigId;
    private String soundWaveConfigId;
    private String tagConfigId;
    private String designationConfigId;
    private String pure;
    private BeautyAccountInfoVO beautyAccountInfo;
    private String authType;
    private String isGuildMember;
    private String showRelationshipCard;
    private String hiddenRelationship;
    private String isBlack;
    private List<String> imgs;
    private List<String> imgsSmall;
    private List<String> tags;
    private String affiliatedGuildName;
    private Object relationshipInfo;
    private String giftHailTotalNum;
    private String giftHailCompleteNum;
    private String isConcern;
    private String isNewBie;
}
