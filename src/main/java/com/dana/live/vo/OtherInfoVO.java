package com.dana.live.vo;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.util.List;

@Data
public class OtherInfoVO {

    /** 用户ID */
    @JsonProperty("uid")
    private String uid;

    private String rid;

    /** Dana号 */
    @JsonProperty("danaId")
    private String danaId;

    /** 昵称 */
    @JsonProperty("nickname")
    private String nickname;

    /** 头像 */
    @JsonProperty("avatar")
    private String avatar;

    private Integer status;

    /** 性别（1-男，2-女） */
    @JsonProperty("sex")
    private Integer sex;

    /** 个性签名/简介 */
    @JsonProperty("desc")
    private String desc;

    /** 等级 */
    @JsonProperty("level")
    private Integer level;

    /** 财富等级 */
    @JsonProperty("wealthLevel")
    private Integer wealthLevel;

    /** 财富当前等级进度 */
    @JsonProperty("wealthThisLevelNum")
    private Integer wealthThisLevelNum;

    /** 财富下一级所需进度 */
    @JsonProperty("wealthNextLevelNum")
    private Integer wealthNextLevelNum;

    /** 财富本级起始值 */
    @JsonProperty("wealthThisLevelStartNum")
    private Integer wealthThisLevelStartNum;

    /** 魅力等级 */
    @JsonProperty("charmLevel")
    private Integer charmLevel;

    /** 贵族等级 */
    @JsonProperty("nobleLevel")
    private Integer nobleLevel;

    /** 贵族等级名称 */
    @JsonProperty("nobleLevelName")
    private String nobleLevelName;

    /** 粉丝数 */
    @JsonProperty("fansNum")
    private Integer fansNum;

    /** 关注数 */
    @JsonProperty("followNum")
    private Integer followNum;

    /** 访客数 */
    @JsonProperty("visitorNum")
    private Integer visitorNum;

    /** 头像框ID */
    @JsonProperty("avatarFrameDressConfigId")
    private Integer avatarFrameDressConfigId;

    /** 气泡框ID */
    @JsonProperty("bubbleDressConfigId")
    private Integer bubbleDressConfigId;

    /** 角色（0-普通用户，2-管理员，3-superAdmin，9-房主） */
    @JsonProperty("role")
    private String role;

    /** 头像大图 */
    @JsonProperty("headImg")
    private String headImg;

    /** 头像普通图 */
    @JsonProperty("headImgNormal")
    private String headImgNormal;

    /** 国家 */
    @JsonProperty("country")
    private String country;

    /** 国家图标 */
    @JsonProperty("countryIcon")
    private String countryIcon;

    /** 国家代码 */
    @JsonProperty("countryCode")
    private String countryCode;

    /** 标签列表 */
    @JsonProperty("tags")
    private List<TagVO> tags;

    /** 勋章列表 */
    @JsonProperty("medals")
    private List<MedalVO> medals;

    /** 头衔列表 */
    @JsonProperty("titles")
    private List<MedalVO> titles;

    /** 礼物墙 */
    @JsonProperty("giftWall")
    private GiftWallVO giftWall;

    @JsonProperty("coinall")
    private Long coinall;
    @JsonProperty("coinrank")
    private String coinrank;
    @JsonProperty("beautyUid")
    private String beautyUid;
    @JsonProperty("birthday")
    private String birthday;
    @JsonProperty("age")
    private Integer age;
    @JsonProperty("score")
    private Integer score;
    @JsonProperty("integral")
    private Integer integral;
    @JsonProperty("nextLevelNum")
    private Integer nextLevelNum;
    @JsonProperty("rankLevel")
    private Integer rankLevel;
    @JsonProperty("avatarFrame")
    private String avatarFrame;
    @JsonProperty("titleFrame")
    private String titleFrame;
    @JsonProperty("userType")
    private Integer userType;
    @JsonProperty("pure")
    private Integer pure;
    @JsonProperty("payUrl")
    private String payUrl;
    @JsonProperty("constellation")
    private String constellation;
    @JsonProperty("beautyAccountInfo")
    private Object beautyAccountInfo;
    @JsonProperty("authType")
    private String authType;
    @JsonProperty("isGuildMember")
    private Boolean isGuildMember;
    @JsonProperty("isOfficialAccount")
    private Integer isOfficialAccount;
    @JsonProperty("nobleLevelEndTime")
    private Long nobleLevelEndTime;
    @JsonProperty("realNameType")
    private Integer realNameType;
    @JsonProperty("showRelationshipCard")
    private Boolean showRelationshipCard;
    @JsonProperty("hiddenRelationship")
    private Boolean hiddenRelationship;
    @JsonProperty("luckyCoin")
    private Integer luckyCoin;
    @JsonProperty("authenticationType")
    private Integer authenticationType;
    @JsonProperty("inRuid")
    private String inRuid;
    @JsonProperty("userStatus")
    private Integer userStatus;
    @JsonProperty("isBlack")
    private Boolean isBlack;
    @JsonProperty("isConcern")
    private Integer isConcern;
    @JsonProperty("imgs")
    private List<String> imgs;
    @JsonProperty("imgsSmall")
    private List<String> imgsSmall;
    @JsonProperty("roomTitle")
    private String roomTitle;
    @JsonProperty("poster")
    private String poster;
    @JsonProperty("affiliatedGuildName")
    private String affiliatedGuildName;
    @JsonProperty("relationshipInfo")
    private Object relationshipInfo;
    @JsonProperty("giftHailTotalNum")
    private Integer giftHailTotalNum;
    @JsonProperty("giftHailCompleteNum")
    private Integer giftHailCompleteNum;
}