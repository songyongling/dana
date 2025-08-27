package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class RelationshipApplyInfoVO {
    /** 申请ID */
    @JsonProperty("id")
    private String id;

    /** 申请人ID */
    @JsonProperty("fromUid")
    private String fromUid;

    /** 申请人昵称 */
    @JsonProperty("fromNickname")
    private String fromNickname;

    /** 申请人头像 */
    @JsonProperty("fromHeadImg")
    private String fromHeadImg;

    /** 被申请人ID */
    @JsonProperty("toUid")
    private String toUid;

    /** 被申请人昵称 */
    @JsonProperty("toNickname")
    private String toNickname;

    /** 被申请人头像 */
    @JsonProperty("toHeadImg")
    private String toHeadImg;

    /** 申请状态（如：待处理、已同意、已拒绝） */
    @JsonProperty("status")
    private String status;

    /** 申请时间 */
    @JsonProperty("applyTime")
    private Long applyTime;

    private InfoVO userInfo;
    private InfoVO oppositeInfo;
    private String type;
    private String typeFormat;
}
