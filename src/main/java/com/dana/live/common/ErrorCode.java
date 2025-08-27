package com.dana.live.common;

import lombok.Getter;

/**
 * 错误码枚举
 */
@Getter
public enum ErrorCode {
    // 通用错误
    SUCCESS(200, "操作成功"),
    FAILURE(500, "操作失败"),
    PARAM_ERROR(400, "参数错误"),
    UNAUTHORIZED(401, "未登录或token失效"),
    FORBIDDEN(403, "无权限访问"),
    RESOURCE_NOT_FOUND(404, "资源不存在"),

    // 用户相关错误
    USER_NOT_FOUND(10001, "用户不存在"),
    USER_ALREADY_EXISTS(10002, "用户已存在"),
    PASSWORD_ERROR(10003, "密码错误"),

    // 房间相关错误
    ROOM_NOT_FOUND(20001, "房间不存在"),
    ROOM_FORBIDDEN(20002, "无权限访问房间"),
    ROOM_FULL(20003, "房间已满"),

    // 礼物相关错误码（23000-23999）
    GIFT_NOT_FOUND(23001, "礼物不存在"),
    GIFT_SEND_FAILED(23002, "礼物发送失败"),

    // 照片墙相关错误码（23000-23999）
    ALBUM_NOT_FOUND(23001, "照片不存在或已删除"),

    // 业务操作错误
    OPERATION_DENIED(30001, "操作被拒绝"),
    DATA_CONFLICT(30002, "数据冲突"),
    SYSTEM_BUSY(30003, "系统繁忙，请稍后再试"),

    // 积分相关错误码（20000-20999）
    INSUFFICIENT_POINTS(40001, "积分不足"),
    POINT_DEDUCT_FAILED(40002, "积分扣减失败"),
    POINT_FREEZE_FAILED(40003, "积分冻结失败"),

    // 贵族相关错误码（21000-21999）
    NOBLE_LEVEL_NOT_EXIST(51001, "贵族等级不存在"),
    NOBLE_BUY_FAILED(51002, "贵族购买失败"),
    NOBLE_ALREADY_ACTIVE(51003, "贵族已激活，无需重复购买"),

    BUSINESS_ERROR(61001, "业务异常"),

    PRODUCT_NOT_FOUND(62001, "商品不存在"),

    // 订单相关错误码
    ORDER_NOT_FOUND(40010, "订单不存在或已删除"),
    ORDER_STATUS_ERROR(40011, "订单状态异常，无法操作"),
    PAYMENT_VERIFY_FAILED(40012, "支付验证失败，可能是无效的购买凭证"),
    ORDER_EXPIRED(40013, "订单已过期，请重新下单"),
    SYSTEM_ERROR(40015, "系统异常，请稍后再试"),
    DUPLICATE_PAYMENT(40014, "订单已支付，请勿重复验证"),

    // 新增错误码
    INSUFFICIENT_BALANCE(40020, "余额不足"),
    CONCURRENCY_CONFLICT(40021, "并发冲突，请重试"),

    PAYMENT_FAILED(50001, "支付失败");



    private final int code;
    private final String message;

    ErrorCode(int code, String message) {
        this.code = code;
        this.message = message;
    }
}
