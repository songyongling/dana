package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 虚拟道具实体（座驾、头饰等）
 */
@Data
@TableName("virtual_prop")
public class VirtualProp {
    /** 道具ID */
    @TableId("id")
    private String id;
    /** 道具名称 */
    @TableField("name")
    private String name;
    /** 类型：vehicle-座驾，headwear-头饰 */
    @TableField("type")
    private String type;
    /** 图标URL */
    @TableField("icon")
    private String icon;
    /** 3D模型URL */
    @TableField("model")
    private String model;
    /** 描述 */
    @TableField("intro")
    private String intro;
    private String url;
    @TableField("mp4_url")
    private String mp4Url;
    private String welcome;
    /** 有效期（秒，-1=永久） */
    @TableField("duration")
    private Integer duration;
    /** 状态：1-有效，0-下架 */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;

    /**
     * 根据type类型返回对应的数字字符串
     * vehicle-1, headwear-2, chatBubble-3, effect-4
     */
    public static Integer typeToCode(String type) {
        if (type == null) return null;
        switch (type) {
            case "vehicle":
                return 1;
            case "headwear":
                return 2;
            case "chatBubble":
                return 3;
            case "effect":
                return 4;
            default:
                return 0;
        }
    }

    /**
     * 获取当前对象type的数字字符串
     */
    public Integer getTypeCode() {
        return typeToCode(this.type);
    }
}