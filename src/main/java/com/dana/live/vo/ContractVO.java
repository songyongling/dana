package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class ContractVO {
    /** 用户ID */
    @JsonProperty("uid")
    private String uid;

    /** 昵称 */
    @JsonProperty("nickname")
    private String nickname;

    /** 头像 */
    @JsonProperty("headImg")
    private String headImg;

    /** 性别 */
    @JsonProperty("sex")
    private String sex;

    /** 关系描述 */
    @JsonProperty("desc")
    private String desc;

    /** 关系等级 */
    @JsonProperty("level")
    private String level;

    /** 关系类型 */
    @JsonProperty("type")
    private String type;

    /** 关系类型格式化（如“兄弟”、“情侣”等） */
    @JsonProperty("typeFormat")
    private String typeFormat;

    /** 当前亲密度 */
    @JsonProperty("intimacy")
    private String intimacy;

    /** 下一级所需亲密度 */
    @JsonProperty("nextIntimacy")
    private String nextIntimacy;

    /** 距下一级还差多少亲密度 */
    @JsonProperty("diffIntimacy")
    private String diffIntimacy;
}
