package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class CpVO {

    /** CP关系ID */
    @JsonProperty("id")
    private String id;

    /** 用户ID */
    @JsonProperty("uid")
    private String uid;

    /** 用户昵称 */
    @JsonProperty("nickname")
    private String nickname;

    /** 用户头像 */
    @JsonProperty("avatar")
    private String avatar;

    /** CP对象ID */
    @JsonProperty("cpUid")
    private String cpUid;

    /** CP对象昵称 */
    @JsonProperty("cpNickname")
    private String cpNickname;

    /** CP对象头像 */
    @JsonProperty("cpAvatar")
    private String cpAvatar;

    /** 创建时间（时间戳） */
    @JsonProperty("createTime")
    private Long createTime;

    /** 状态（如1-正常，0-已取消等） */
    @JsonProperty("status")
    private Integer status;
}
