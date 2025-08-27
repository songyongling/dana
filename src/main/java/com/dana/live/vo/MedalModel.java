package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.util.List;



/**
 * 勋章VO
 */
@Data
public class MedalModel {

    /** 用户ID */
    @JsonProperty("uid")
    private String uid;

    /** 勋章ID */
    @JsonProperty("medalId")
    private Integer medalId;

    /** 勋章佩戴结束时间（时间戳） */
    @JsonProperty("endTime")
    private Integer endTime;

    /** 佩戴状态（如 0-未佩戴，1-已佩戴） */
    @JsonProperty("wearStatus")
    private Integer wearStatus;

    /** 勋章获得/创建时间（时间戳） */
    @JsonProperty("createTime")
    private Integer createTime;

    /** 勋章实际获得时间（时间戳） */
    @JsonProperty("obtainTime")
    private Integer obtainTime;

    /** 勋章信息最后更新时间（时间戳） */
    @JsonProperty("updateTime")
    private Integer updateTime;

    /** 佩戴天数/有效天数 */
    @JsonProperty("day")
    private Integer day;

    /** 是否被选中 */
    @JsonProperty("select")
    private Boolean select;

    /** 选中的下标索引 */
    @JsonProperty("selectIndex")
    private Integer selectIndex;

    /** 勋章记录ID */
    @JsonProperty("id")
    private Integer id;

    /** 勋章分组ID */
    @JsonProperty("groupId")
    private Integer groupId;

    /** 勋章名称 */
    @JsonProperty("name")
    private String name;

    /** 获得该勋章所需的数值 */
    @JsonProperty("needValue")
    private Double needValue;

    /** 当前用户的数值进度 */
    @JsonProperty("nowValue")
    private Double nowValue;

    /** 勋章图片URL */
    @JsonProperty("pic")
    private String pic;

    /** 勋章可见状态（如 0-不可见，1-可见） */
    @JsonProperty("state")
    private Integer state;

    /** 排序字段 */
    @JsonProperty("sort")
    private Integer sort;

    /** 勋章描述 */
    @JsonProperty("description")
    private String description;

    /** 子勋章列表（递归结构） */
    @JsonProperty("list")
    private List<MedalModel> list;

    /** 勋章分组名称 */
    @JsonProperty("groupName")
    private String groupName;

    /** 勋章分组类型 */
    @JsonProperty("groupType")
    private Integer groupType;

    /** 分组等级开关（如 0-关闭，1-开启） */
    @JsonProperty("groupLevelSwitch")
    private Integer groupLevelSwitch;

    /** 分组等级来源 */
    @JsonProperty("groupLevelSource")
    private Integer groupLevelSource;

    /** 分组状态（如 0-无效，1-有效） */
    @JsonProperty("groupState")
    private Integer groupState;

    /** 分组排序 */
    @JsonProperty("groupSort")
    private Integer groupSort;

    /** 分组描述 */
    @JsonProperty("groupDescription")
    private String groupDescription;

    /** 用户是否拥有该勋章（如 0-未拥有，1-已拥有） */
    @JsonProperty("userState")
    private Integer userState;

    /** 勋章大图URL */
    @JsonProperty("dpic")
    private String dpic;

    /** 勋章小图URL */
    @JsonProperty("smallPic")
    private String smallPic;

    /** 跳转链接 */
    @JsonProperty("skipUrl")
    private String skipUrl;
}
