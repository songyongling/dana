package com.dana.live.vo;

import lombok.Data;
import java.io.Serializable;

/**
 * 订单验证结果视图对象
 */
@Data
public class VerifyResultVO implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 订单ID
     */
    private String orderId;

    /**
     * 验证状态：1-验证成功，0-验证失败
     */
    private Integer verifyStatus;

    /**
     * 状态描述（如"支付成功"、"订单已失效"）
     */
    private String message;

    /**
     * 交易ID（支付平台返回，验证成功时非空）
     */
    private String transactionId;

    /**
     * 发放的金币数量（验证成功时非空）
     */
    private Long grantedGold;

    /**
     * 发放的钻石数量（验证成功时非空）
     */
    private Long grantedDiamond;

    /**
     * 验证时间（时间戳，毫秒）
     */
    private Long verifyTime;

    /**
     * 订单状态：0-待支付，1-支付成功，2-支付失败，3-已失效
     */
    private Integer status;
}