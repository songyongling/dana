package com.dana.live.service.impl;

import cn.hutool.core.util.IdUtil;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.entity.PaymentOrder;
import com.dana.live.entity.PaymentProduct;
import com.dana.live.entity.UserWallet;
import com.dana.live.mapper.PaymentOrderMapper;
import com.dana.live.mapper.PaymentProductMapper;
import com.dana.live.mapper.UserWalletMapper;
import com.dana.live.service.ApplePaymentService;
import com.dana.live.service.GooglePlayService;
import com.dana.live.service.PaymentOrderService;
import com.dana.live.utils.UserUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.Objects;

@Service
public class PaymentOrderServiceImpl implements PaymentOrderService {
    @Autowired
    private PaymentOrderMapper orderMapper;
    @Autowired
    private PaymentProductMapper productMapper;
    @Autowired
    private UserWalletMapper userWalletMapper;
    @Autowired
    private GooglePlayService googlePlayService; // Google Play验证服务
    @Autowired
    private ApplePaymentService applePayService; // Apple Pay验证服务

    @Override
    @Transactional
    public String createOrder(String goodsId, Integer goodsType, String platform) {
        // 1. 校验商品是否存在且可用
        PaymentProduct product = productMapper.selectById(goodsId);
        if (product == null || product.getStatus() != 1) {
            throw new BusinessException(ErrorCode.PRODUCT_NOT_FOUND, "商品不存在或已下架");
        }

        // 2. 创建订单
        PaymentOrder order = new PaymentOrder();
        order.setOrderId(IdUtil.fastSimpleUUID());
        order.setUserId(Objects.requireNonNull(UserUtils.getCurrentUserId()).toString());
        order.setProductId(product.getProductId());
        order.setAmount(product.getPrice());
        order.setStatus(0); // 待支付
        order.setPlatform(platform);
        order.setCreateTime(new Date());
        //goodsType 1: 金币 2: 钻石
        if (goodsType == 1) {
            order.setCoinAmount(product.getCoinAmount());
        } else if (goodsType == 2) {
            order.setDiamondAmount(product.getDiamondAmount());
        }
        orderMapper.insert(order);
        return order.getOrderId();
    }

    @Override
    @Transactional
    public Boolean verifyOrder(String orderId, String goodsId, String purchaseToken, String purchaseId) {
        // 1. 查询订单
        PaymentOrder order = orderMapper.selectById(orderId);
        if (order == null) {
            throw new BusinessException(ErrorCode.ORDER_NOT_FOUND, "订单不存在");
        }
        if (order.getStatus() != 0) {
            throw new BusinessException(ErrorCode.BUSINESS_ERROR, "订单已处理");
        }
        if (!order.getProductId().equals(goodsId)) {
            throw new BusinessException(ErrorCode.BUSINESS_ERROR, "商品ID不匹配");
        }

        // 2. 平台验证（示例：Google/Apple）
        boolean valid = false;
        if ("google".equalsIgnoreCase(order.getPlatform())) {
            valid = googlePlayService.verifyPurchase(goodsId, purchaseToken, purchaseId);
        } else if ("apple".equalsIgnoreCase(order.getPlatform())) {
            valid = applePayService.verifyAppleOrder(goodsId, orderId, purchaseToken, purchaseId);
        } else {
            throw new BusinessException(ErrorCode.BUSINESS_ERROR, "不支持的平台类型");
        }
        if (!valid) {
            throw new BusinessException(ErrorCode.BUSINESS_ERROR, "订单校验失败");
        }

        // 3. 更新订单状态为已支付
        order.setStatus(1);
        order.setPayTime(new Date());
        order.setTransactionId(purchaseId);
        orderMapper.updateById(order);

        // 4. 发放货币
        grantCurrency(order.getUserId(), order.getProductId());

        return true;
    }

    // 发放货币
    private void grantCurrency(String userId, String productId) {
        PaymentProduct product = productMapper.selectById(productId);
        if (product == null) {
            throw new BusinessException(ErrorCode.PRODUCT_NOT_FOUND, "商品不存在");
        }

        LambdaUpdateWrapper<UserWallet> updateWrapper = new LambdaUpdateWrapper<UserWallet>()
                .eq(UserWallet::getUserId, userId)
                .set(UserWallet::getUpdateTime, new Date());

        boolean needUpdate = false;
        if (product.getCoinAmount() != null && product.getCoinAmount() > 0) {
            updateWrapper.setSql("gold = gold + " + product.getCoinAmount());
            needUpdate = true;
        }
        if (product.getDiamondAmount() != null && product.getDiamondAmount() > 0) {
            updateWrapper.setSql("diamond = diamond + " + product.getDiamondAmount());
            needUpdate = true;
        }
        if (!needUpdate) {
            // 没有可发放的货币
            return;
        }
        int rows = userWalletMapper.update(null, updateWrapper);
        if (rows == 0) {
            // 用户钱包不存在，初始化并发放
            UserWallet wallet = new UserWallet();
            wallet.setUserId(Long.valueOf(userId));
            wallet.setGold(product.getCoinAmount() != null ? product.getCoinAmount() : 0L);
            wallet.setDiamond(product.getDiamondAmount() != null ? product.getDiamondAmount() : 0L);
            wallet.setUpdateTime(new Date());
            userWalletMapper.insert(wallet);
        }
    }
}