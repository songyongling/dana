package com.dana.live.dto;

import lombok.Data;
import javax.validation.constraints.NotBlank;
import java.io.Serializable;

/**
 * 订单创建请求DTO
 */
@Data
public class OrderCreateDTO implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 商品ID（必传，与支付平台商品ID一致）
     */
    @NotBlank(message = "商品ID不能为空")
    private String productId;

    /**
     * 支付方式（可选，如"google_pay"，默认由平台接口决定）
     */
    private String payMethod;

    /**
     * 优惠券ID（可选，用于抵扣金额）
     */
    private String couponId;

    /**
     * 客户端IP（可选，用于风控）
     */
    private String clientIp;

    /**
     * 设备信息（可选，如设备型号、系统版本）
     */
    private String deviceInfo;
}