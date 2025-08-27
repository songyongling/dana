package com.dana.live.common.constants;

/**
 * Redis 键常量
 */
public class RedisKeyConstants {
    /**
     * 用户钱包信息缓存（格式：USER_WALLET:{userId}）
     */
    public static final String USER_WALLET = "USER_WALLET:";

    /**
     * 用户每日签到缓存（格式：USER_SIGN_IN:{userId}:{yyyyMMdd}）
     */
    public static final String USER_SIGN_IN = "USER_SIGN_IN:";

    /**
     * 防重复提交令牌（格式：REQUEST_TOKEN:{token}）
     */
    public static final String REQUEST_TOKEN = "REQUEST_TOKEN:";

    /**
     * 商品库存缓存（格式：PRODUCT_STOCK:{productId}）
     */
    public static final String PRODUCT_STOCK = "PRODUCT_STOCK:";

    // 其他Redis键常量...
}
