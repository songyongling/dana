package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.dto.BuyNobleRequestDTO;
import com.dana.live.dto.NobleConfigDTO;
import com.dana.live.dto.NobleDetailDTO;
import com.dana.live.entity.NobleConfig;
import com.dana.live.entity.UserNoble;
import com.dana.live.mapper.NobleConfigMapper;
import com.dana.live.mapper.UserNobleMapper;
import com.dana.live.service.NobleService;
import com.dana.live.service.PointService;
import org.apache.commons.lang3.time.DateUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class NobleServiceImpl implements NobleService {

    @Autowired
    private UserNobleMapper userNobleMapper;

    @Autowired
    private NobleConfigMapper nobleConfigMapper;

    @Autowired
    private PointService pointService;

    @Override
    public NobleDetailDTO getUserNobleDetail(String userId) {
        // 1. 查询用户当前贵族信息
        UserNoble userNoble = userNobleMapper.selectOne(
                new QueryWrapper<UserNoble>().eq("user_id", userId)
        );
        if (userNoble == null) {
            // 用户未开通贵族，初始化默认数据
            userNoble = new UserNoble();
            userNoble.setUserId(Long.valueOf(userId));
            userNoble.setCurrentLevel(0);
            userNoble.setStatus(0);
        }

        // 2. 构建返回DTO
        NobleDetailDTO dto = new NobleDetailDTO();
        dto.setCurrentLevel(userNoble.getCurrentLevel());
        dto.setRemainingPoints(userNoble.getRemainingPoints());

        // 3. 判断是否过期
        if (userNoble.getExpireTime() != null) {
            dto.setIsExpired(new Date().after(userNoble.getExpireTime()));
            dto.setExpireTime(userNoble.getExpireTime());
        } else {
            dto.setIsExpired(false);
        }

        // 4. 补充当前等级配置（若为非贵族，等级0无配置）
        if (userNoble.getCurrentLevel() > 0) {
            NobleConfig currentConfig = nobleConfigMapper.selectById(userNoble.getCurrentLevel());
            if (currentConfig != null) {
                dto.setCurrentLevelName(currentConfig.getName());
                dto.setCurrentLevelIcon(currentConfig.getIcon());
                dto.setCurrentPrivileges(currentConfig.getPrivileges());
            }
        }

        // 5. 补充下一等级配置（若当前等级不是最高级）
        Integer nextLevel = userNoble.getCurrentLevel() + 1;
        NobleConfig nextConfig = nobleConfigMapper.selectById(nextLevel);
        dto.setNextLevelConfig(nextConfig);

        return dto;
    }

    @Override
    public List<NobleConfigDTO> getNobleConfigs() {
        // 查询所有贵族配置（按等级升序）
        List<NobleConfig> configs = nobleConfigMapper.selectList(
                new QueryWrapper<NobleConfig>().orderByAsc("level")
        );
        // 转换为DTO
        return configs.stream().map(config -> {
            NobleConfigDTO dto = new NobleConfigDTO();
            BeanUtils.copyProperties(config, dto);
            return dto;
        }).collect(Collectors.toList());
    }

    @Transactional // 事务保证：扣积分和更新贵族信息原子性
    @Override
    public NobleDetailDTO buyNobleLevel(BuyNobleRequestDTO request) {
        String userId = request.getUserId();
        Integer targetLevel = request.getTargetLevel();

        // 1. 查询目标等级配置
        NobleConfig targetConfig = nobleConfigMapper.selectById(targetLevel);
        if (targetConfig == null) {
            throw new BusinessException(ErrorCode.NOBLE_LEVEL_NOT_EXIST, "目标贵族等级不存在");
        }

        // 2. 查询用户当前贵族信息
        UserNoble userNoble = userNobleMapper.selectOne(new QueryWrapper<UserNoble>().eq("user_id", userId));
        if (userNoble == null) {
            userNoble = new UserNoble();
            userNoble.setUserId(Long.valueOf(userId));
            userNoble.setCurrentLevel(0); // 初始为非贵族
        }

        // 3. 校验目标等级（必须>=当前等级）
        if (targetLevel < userNoble.getCurrentLevel()) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "目标等级不能低于当前等级");
        }

        // 4. 扣减用户积分（假设积分系统接口）
        Long requiredPoints = targetConfig.getRequiredPoints();
        boolean deductSuccess = pointService.deductPoints(userId, requiredPoints);
        if (!deductSuccess) {
            throw new BusinessException(ErrorCode.INSUFFICIENT_POINTS, "积分不足，无法购买");
        }

        // 5. 更新用户贵族信息
        userNoble.setCurrentLevel(targetLevel);
        userNoble.setActivateTime(new Date());
        // 计算过期时间（若为永久则为null）
        if (targetConfig.getValidityDays() != -1) {
            userNoble.setExpireTime(DateUtils.addDays(new Date(), targetConfig.getValidityDays()));
        } else {
            userNoble.setExpireTime(null);
        }
        userNoble.setStatus(1); // 激活状态
        // 计算距离下一等级的积分（若为最高等级则为0）
        NobleConfig nextConfig = nobleConfigMapper.selectById(targetLevel + 1);
        userNoble.setRemainingPoints(nextConfig != null ? nextConfig.getRequiredPoints() : 0L);

        // 6. 保存用户贵族信息（新增或更新）
        if (StringUtils.isBlank(userNoble.getId())) {
            userNobleMapper.insert(userNoble);
        } else {
            userNobleMapper.updateById(userNoble);
        }

        // 7. 返回更新后的贵族详情
        return getUserNobleDetail(userId);
    }
}
