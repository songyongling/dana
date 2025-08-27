package com.dana.live.dto;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.util.List;

@Data
public class RoomUserDetailDTO {
    private String uid;
    private String danaId;
    private String nickname;
    private String avatar;
    private Integer status;
    private Integer coinall;
    private String coinrank;
    private Integer level;
    private String beautyUid;
    private String birthday;
    private Integer age;
    private Integer sex;
    private Integer score;
    private Integer nobleLevel;
    private String nobleLevelName;
    private Integer wealthLevel;
    private Integer wealthThisLevelNum;
    private Integer wealthThisLevelStartNum;
    private Integer wealthNextLevelNum;
    private Integer charmLevel;
    private Integer isNewBie;
    private Integer integral;
    private String headImgNormal;
    private String headImg;
    private String desc;
    private Integer coin;
    private Integer diamond;
    private Integer nextLevelNum;
    private Integer avatarFrameDressConfigId;
    private Integer bubbleDressConfigId;
    private Integer thisLevelNum;
    private Integer rankLevel;
    private String userUsedAvatarFrame;
    private String userUsedAvatarFrameMp4;
    private String titleFrame;
    private Integer userType;
    private Integer fansNum;
    private Integer followNum;
    private Integer visitorNum;
    private Integer pure;
    private String payUrl;
    private String constellation;
    private BeautyAccountInfoVO beautyAccountInfo;
    private Integer authType;
    private Integer isGuildMember;
    private Integer isOfficialAccount;
    private String nobleLevelEndTime;
    private Integer realNameType;
    private Integer showRelationshipCard;
    private Integer hiddenRelationship;
    private Integer luckyCoin;
    private Integer authenticationType;
    private String inRuid;
    private Integer userStatus;
    private Integer isBlack;
    private Integer isConcern;
    private List<String> imgs;
    private List<String> imgsSmall;
    private List<TagVO> tags;
    private GiftWallVO giftWall;
    private String roomTitle;
    private String poster;
    private String affiliatedGuildName;
    private RelationshipInfoVO relationshipInfo;
    private Integer giftHailTotalNum;
    private Integer giftHailCompleteNum;
    private String userUsedDesignationFrame;
    private String country;
    private String countryIcon;
    private String countryCode;
    private Boolean initRoom;
    private String role;
    private String userUsedVisitingCardFrame;
    private Integer visitingCardConfigId;
    private List<MedalVO> medals;
    private List<TitleVO> titles;
    private Integer medalNum;
    private List<MedalVO> showMedals;

    @Data
    @AllArgsConstructor
    public static class TagVO {
        private Integer tagId;
        private String tagName;
    }

    @Data
    @AllArgsConstructor
    public static class MedalVO {
        private Integer medalId;
        private String medalName;
    }

    @Data
    @AllArgsConstructor
    public static class TitleVO {
        private Integer titleId;
        private String titleName;
    }

    @Data
    public static class GiftWallVO {
        private Integer wallId;
        private String wallName;
    }

    @Data
    public static class RelationshipInfoVO {
        private Integer relationType;
        private String targetId;
    }

    @Data
    public static class BeautyAccountInfoVO {
        private String beautyId;
        private String beautyName;
    }
}
