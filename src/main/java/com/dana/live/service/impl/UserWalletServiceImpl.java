package com.dana.live.service.impl;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.IdUtil;
import cn.hutool.core.util.NumberUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.common.ExchangeType;
import com.dana.live.common.RechargeType;
import com.dana.live.common.constants.RedisKeyConstants;
import com.dana.live.entity.ExchangeRecord;
import com.dana.live.entity.RechargeRecord;
import com.dana.live.entity.UserWallet;
import com.dana.live.mapper.ExchangeRecordMapper;
import com.dana.live.mapper.RechargeRecordMapper;
import com.dana.live.mapper.UserWalletMapper;
import com.dana.live.service.UserWalletService;
import com.dana.live.utils.UserUtils;
import com.dana.live.vo.RechargeRecordVO;
import com.dana.live.vo.UserWalletVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Slf4j
public class UserWalletServiceImpl implements UserWalletService {
    @Autowired
    private UserWalletMapper userWalletMapper;
    @Autowired
    private ExchangeRecordMapper recordMapper;
    @Autowired
    private RechargeRecordMapper rechargeRecordMapper;
    @Autowired
    private RedisTemplate<String, Object> redisTemplate;

    // 兑换比例配置（可从配置中心获取）
    private static final int EXCHANGE_RATE = 10; // 1钻石=10金币

    @Override
    public UserWalletVO getWalletInfo() {
        Long userId = UserUtils.getCurrentUserId();
        UserWallet wallet = userWalletMapper.selectByUserId(userId);

        if (wallet == null) {
            // 初始化用户钱包
            wallet = initUserWallet(userId);
        }

        UserWalletVO vo = new UserWalletVO();
        vo.setProxyUser(true);
        vo.setCoinTotal(wallet.getGold());
        vo.setDiamondTotal(wallet.getDiamond());
        return vo;
    }

    private UserWallet initUserWallet(Long userId) {
        UserWallet wallet = new UserWallet();
        wallet.setUserId(userId);
        wallet.setGold(0L);
        wallet.setDiamond(0L);
        wallet.setUpdateTime(new Date());
        userWalletMapper.insert(wallet);
        return wallet;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public Boolean exchangeDiamondToGold(String diamond) {
        Long userId = UserUtils.getCurrentUserId();
        // 1. 获取用户钱包
        UserWallet wallet = userWalletMapper.selectOne(
                new QueryWrapper<UserWallet>().eq("userId", userId)
        );

        if (wallet == null) {
            throw new BusinessException(ErrorCode.RESOURCE_NOT_FOUND, "用户钱包不存在");
        }

        // 2. 校验钻石余额
        long diamondToExchange = Long.parseLong(diamond);
        if (wallet.getDiamond() < diamondToExchange) {
            throw new BusinessException(ErrorCode.INSUFFICIENT_BALANCE, "钻石余额不足");
        }

        // 3. 计算兑换后的金币数量
        long goldToAdd = diamondToExchange * EXCHANGE_RATE;

        // 4. 更新钱包（使用CAS防止并发问题）
        LambdaUpdateWrapper<UserWallet> updateWrapper = new LambdaUpdateWrapper<UserWallet>()
                .eq(UserWallet::getUserId, userId)
                .eq(UserWallet::getDiamond, wallet.getDiamond()) // 版本控制
                .setSql("diamond = diamond - " + diamondToExchange)
                .setSql("gold = gold + " + goldToAdd)
                .set(UserWallet::getUpdateTime, new Date());

        int rows = userWalletMapper.update(null, updateWrapper);

        if (rows == 0) {
            throw new BusinessException(ErrorCode.CONCURRENCY_CONFLICT, "操作冲突，请重试");
        }

        // 5. 记录兑换日志
        recordExchange(userId, diamondToExchange, goldToAdd);

        // 6. 清除钱包缓存
        clearWalletCache(userId);

        return true;
    }

    // 记录兑换日志
    private void recordExchange(Long userId, long diamondUsed, long goldGained) {
        ExchangeRecord record = new ExchangeRecord();
        record.setId(IdUtil.fastSimpleUUID());
        record.setUserId(userId);
        record.setExchangeType(ExchangeType.DIAMOND_TO_GOLD.getCode());
        record.setAmountOut(diamondUsed);
        record.setAmountIn(goldGained);
        record.setExchangeRate(EXCHANGE_RATE);
        record.setCreateTime(new Date());

        recordMapper.insert(record);
    }

    // 清除钱包缓存
    private void clearWalletCache(Long userId) {
        String cacheKey = RedisKeyConstants.USER_WALLET + userId;
        redisTemplate.delete(cacheKey);
    }

    @Override
    public Page<RechargeRecordVO> getRechargeRecords(String status, String date, String type, Integer pageNum, Integer pageSize) {
        // 构建分页条件
        Long userId = UserUtils.getCurrentUserId();
        Page<RechargeRecord> page = new Page<>(pageNum, pageSize);

        // 查询充值记录（按时间倒序）
        QueryWrapper<RechargeRecord> queryWrapper = new QueryWrapper<RechargeRecord>()
                .eq("user_id", userId)
                .orderByDesc("create_time");

        // 处理日期过滤条件 (yyyy-MM格式，获取当月的记录)
        if (date != null && !date.trim().isEmpty()) {
            try {
                // 解析输入的yyyy-MM格式日期，获取该月第一天和最后一天
                Date startDate = DateUtil.parse(date + "-01", "yyyy-MM-dd");
                Date endDate = DateUtil.endOfMonth(startDate);
                queryWrapper.ge("createTime", startDate)
                           .le("createTime", endDate);
            } catch (Exception e) {
                log.error("日期格式错误：{}", date);
            }
        }

        // 处理类型过滤条件
        if (type != null && !type.trim().isEmpty()) {
            try {
                int typeCode = Integer.parseInt(type.trim());
                // type="1" 表示金币，type="2" 表示钻石，type="3" 表示充值
                if (typeCode >= 1 && typeCode <= 3) {
                    queryWrapper.eq("type", typeCode);
                }
            } catch (NumberFormatException e) {
                // 类型格式错误时忽略类型过滤条件
                // 可以考虑记录日志或抛出异常
                log.error("类型格式错误：{}", type);
            }
        }

        // 处理状态过滤条件
        if (status != null && !status.trim().isEmpty()) {
            queryWrapper.eq("status", Integer.valueOf(status.trim()));
        }

        Page<RechargeRecord> recordPage = rechargeRecordMapper.selectPage(page, queryWrapper);

        // 转换为VO
        List<RechargeRecordVO> voList = recordPage.getRecords().stream()
                .map(record -> {
                    RechargeRecordVO vo = new RechargeRecordVO();
                    BeanUtils.copyProperties(record, vo);

                    // 设置交易类型描述
                    vo.setTypeDesc(RechargeType.getDescByCode(record.getType()));

                    // 格式化金额和时间
                    vo.setAmountStr(NumberUtil.decimalFormat("0.00", record.getAmount()));
                    vo.setCreateTimeStr(DateUtil.format(record.getCreateTime(), "yyyy-MM-dd HH:mm:ss"));

                    return vo;
                })
                .collect(Collectors.toList());

        // 构建分页结果
        Page<RechargeRecordVO> result = new Page<>();
        result.setTotal(recordPage.getTotal());
        result.setCurrent(recordPage.getCurrent());
        result.setSize(recordPage.getSize()); // 修复：这里应该是setSize而不是setPages
        result.setRecords(voList);

        return result;
    }
}
