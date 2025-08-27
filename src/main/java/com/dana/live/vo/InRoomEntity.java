package com.dana.live.vo;

import lombok.Data;
import java.util.List;

@Data
public class InRoomEntity {
    private RoomInfoVO roomInfo;                // 房间详细信息
    private UserInfoTO userInfo;                // 用户简要信息
    private String isFollow;                    // 是否关注
    private String background;                  // 房间背景图
    private List<SoundUserVO> soundList;        // 麦上用户列表
    private List<ChatMsgVO> chatMsgList;        // 房间聊天消息
    private List<GlobalMsgVO> globalMsgList;    // 全局消息
    private HeadlineVO headline;                // 头条信息
    private List<TopUserVO> topUser;            // 在线观众榜
    private String hasPwd;                      // 是否有房间密码
    private String role;                        // 当前用户在房间角色
    private String p;                           // 备用字段
    private String isCloseChat;                 // 是否关闭公聊
    private String freeSeatSwitch;              // 自由上麦开关
    private String banUserSwitch;               // 禁言用户开关
    private String welcomeSwitch;               // 欢迎语开关
    private String tipContent;                  // 提示内容
    private List<String> forbidDurations;       // 禁言时长选项
    private List<RedEnvelopeVO> redEnvelope;    // 红包列表
    private String onlineUserNum;               // 在线人数
    private String nobleUserNum;                // 贵族人数
    private String roomType;                    // 房间类型
    private Object billboard;                   // 榜单信息
    private Object bossInfo;                    // Boss信息
    private McnVO mcn;                          // MCN信息
    private String pure;                        // 是否纯净模式
    private BeautyAccountInfoVO beautyAccountInfo; // 美颜账号信息
    private String authType;                    // 认证类型
    private String isGuildMember;               // 是否公会成员
    private String showRelationshipCard;        // 是否展示关系卡
    private String hiddenRelationship;          // 是否隐藏关系
    private String isBlack;                     // 是否黑名单
    private List<String> imgs;                  // 相册大图
    private List<String> imgsSmall;             // 相册小图
    private List<String> tags;                  // 用户标签
    private String affiliatedGuildName;         // 所属公会名
    private Object relationshipInfo;            // 关系信息
    private String giftHailTotalNum;            // 礼物总数
    private String giftHailCompleteNum;         // 礼物完成数
    private String isConcern;                   // 是否关注
    private String isNewBie;                    // 是否新手
    // ...如有遗漏可补充
}
