package com.dana.live.dto;

import lombok.Data;

import java.util.List;

// 多人送礼请求DTO
@Data
public class MultiSendGiftDTO {
    /**
     * 接收者ID列表
     */
    private List<String> receiverIds;

    /**
     * 礼物ID
     */
    private String giftId;

    /**
     * 礼物数量
     */
    private Integer count;

    /**
     * 附加消息
     */
    private String message;
}
