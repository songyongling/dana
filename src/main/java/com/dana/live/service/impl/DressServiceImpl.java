package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.dto.*;
import com.dana.live.entity.*;
import com.dana.live.mapper.*;
import com.dana.live.response.DressConfigV2Response;
import com.dana.live.response.DressItem;
import com.dana.live.service.DressService;
import com.dana.live.utils.UserUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class DressServiceImpl implements DressService {
    @Autowired
    private DressConfigMapper dressConfigMapper;
    @Autowired
    private UserDressMapper userDressMapper;
    @Autowired
    private UserWealthLevelMapper userWealthLevelMapper;
    @Autowired
    private WealthLevelConfigMapper wealthLevelConfigMapper;
    @Autowired
    private UserPropMapper userPropMapper;
    @Autowired
    private VirtualPropMapper virtualPropMapper;

    @Override
    public DressConfigV2Response getDressConfigs() {
        List<DressConfig> all = dressConfigMapper.selectList(new QueryWrapper<DressConfig>().eq("status", 1).orderByAsc("sort"));
        DressConfigV2Response resp = new DressConfigV2Response();
        resp.setCars(mapToItems(all, "car"));
        resp.setAvatars(mapToItems(all, "avatar"));
        resp.setChatBubbles(mapToItems(all, "chatBubble"));
        resp.setEffects(mapToItems(all, "effect"));
        resp.setWaves(mapToItems(all, "wave"));
        return resp;
    }

    private List<DressItem> mapToItems(List<DressConfig> all, String type) {
        return all.stream().filter(d -> type.equals(d.getRtype())).map(d -> {
            DressItem item = new DressItem();
            item.setId(d.getId().toString());
            item.setFusion(d.getFusion());
            item.setUrl(d.getUrl());
            item.setMp4(d.getMp4());
            item.setPointNineUrl(d.getPointNineUrl());
            item.setRtype(d.getRtype());
            return item;
        }).collect(Collectors.toList());
    }

    @Override
    public List<DressConfigDTO> getDecorationList(Integer type) {
        Long userId = UserUtils.getCurrentUserId();
        // 1. 查询用户当前佩戴的座驾（type=vehicle，isWearing=1，status=1）
        QueryWrapper<UserProp> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("user_id", userId).eq("is_wearing", 1) // 正在佩戴
                .eq("status", 1); // 道具有效
        List<UserProp> userProp = userPropMapper.selectList(queryWrapper);

        // 2. 未佩戴
        if (userProp == null || userProp.isEmpty()) {
            return null;
        }

        return userProp.stream().map(userPropItem -> {
            // 3. 查询道具详情
            VirtualProp prop = virtualPropMapper.selectOne(new QueryWrapper<VirtualProp>()
                    .eq("id", userPropItem.getPropId())
                    .eq("type", mapTypeToString(type)));
            // 4. 转换为DTO
            return convertToDTO(userPropItem, prop);
        }).collect(Collectors.toList());
    }

    /**
     * 数字类型映射为字符串类型
     */
    private String mapTypeToString(Integer type) {
        if (type == null) return null;
        //// enter, userFrame, chatFrame, wave, others
        switch (type) {
            case 1:
                return "enter";
            case 2:
                return "userFrame";
            case 3:
                return "chatFrame";
            case 4:
                return "wave";
            case 5:
                return "others";
            default:
                return null;
        }
    }

    private DressConfigDTO convertToDTO(UserProp userProp, VirtualProp prop) {
        DressConfigDTO dto = new DressConfigDTO();
        dto.setUid(userProp.getUserId().toString());
        dto.setDid(userProp.getPropId());
        dto.setTitle(prop.getName());
        dto.setBody(new UserPropDTO.Body(prop.getIntro(), prop.getUrl(), prop.getMp4Url(), prop.getWelcome(), null));
        dto.setType(prop.getTypeCode());
        dto.setStatus(prop.getStatus());
        dto.setUpdatedAt(userProp.getUpdateAt().getTime());
        dto.setEndTime(userProp.getExpireTime().getTime());
        dto.setDays((int) ((dto.getEndTime() - dto.getUpdatedAt()) / (1000 * 60 * 60 * 24)));
        return dto;
    }

    @Override
    public List<UserDressDTO> getMyBackPack(String type) {
        Long userId = UserUtils.getCurrentUserId();

        // 1. 关联查询（一次性获取用户装扮+配置信息，支持类型过滤）
        List<UserDressJoinVO> joinVOs = userDressMapper.selectUserDressWithConfig(userId, convertType(type));

        // 2. 直接转换为DTO（省去中间Map和过滤逻辑）
        return joinVOs.stream().map(joinVO -> {
            UserDressDTO dto = new UserDressDTO();
            // 从关联VO中提取dress_config信息
            dto.setDressId(joinVO.getDressId());
            dto.setName(joinVO.getName());
            dto.setIcon(joinVO.getUrl());
            dto.setType(joinVO.getType());
            // 从关联VO中提取user_dress信息
            dto.setIsUsing(joinVO.getIsUsing() == 1);
            dto.setExpireTime(formatExpireTime(joinVO.getExpireTime()));
            dto.setIsExpired(isExpired(joinVO.getExpireTime()));
            return dto;
        }).collect(Collectors.toList());
    }

    private String convertType(String type) {
        if ("1".equals(type)) {
            return "enter";
        } else if ("2".equals(type)) {
            return "userFrame";
        } else if ("3".equals(type)) {
            return "chatFrame";
        } else if ("4".equals(type)) {
            return "wave";
        } else if ("5".equals(type)) {
            return "others";
        } else if ("7".equals(type)) {
            return "title";
        } else {
            return null;
        }
    }

    // 辅助方法：格式化过期时间
    private String formatExpireTime(Date expireTime) {
        if (expireTime == null) return "永久";
        return new SimpleDateFormat("yyyy-MM-dd").format(expireTime);
    }

    // 辅助方法：判断是否过期
    private Boolean isExpired(Date expireTime) {
        if (expireTime == null) return false;
        return new Date().after(expireTime);
    }

    @Override
    public WealthLevelDTO getWealthLevelDetail(String userId) {
        // 1. 查询用户当前财富等级信息
        UserWealthLevel userLevel = userWealthLevelMapper.selectOne(new QueryWrapper<UserWealthLevel>().eq("user_id", userId));
        if (userLevel == null) {
            // 初始化用户财富等级（默认1级）
            userLevel = initUserWealthLevel(userId);
        }

        // 2. 查询当前等级和下一等级配置
        WealthLevelConfig currentConfig = wealthLevelConfigMapper.selectById(userLevel.getCurrentLevel());
        WealthLevelConfig nextConfig = wealthLevelConfigMapper.selectById(userLevel.getCurrentLevel() + 1);

        // 3. 构建DTO
        WealthLevelDTO dto = new WealthLevelDTO();
        dto.setCurrentLevel(currentConfig.getLevel());
        dto.setCurrentLevelName(currentConfig.getName());
        dto.setCurrentLevelIcon(currentConfig.getIcon());
        dto.setCurrentWealth(userLevel.getCurrentWealth());
        dto.setCurrentPrivileges(currentConfig.getPrivileges());

        if (nextConfig != null) {
            dto.setNextLevelRequired(nextConfig.getRequiredWealth());
            dto.setRemainingWealth(nextConfig.getRequiredWealth().intValue() - userLevel.getCurrentWealth().intValue());
        } else {
            dto.setNextLevelRequired(0L);
            dto.setRemainingWealth(0); // 已达最高等级
        }

        return dto;
    }

    // WealthLevelServiceImpl.java
    private UserWealthLevel initUserWealthLevel(String userId) {
        UserWealthLevel userLevel = new UserWealthLevel();
        userLevel.setUserId(Long.valueOf(userId));
        userLevel.setCurrentLevel(1); // 默认1级
        userLevel.setCurrentWealth(0L); // 初始财富值为0

        // 插入数据库
        userWealthLevelMapper.insert(userLevel);
        return userLevel;
    }

    @Transactional
    @Override
    public Integer exchangeDress(String did) {
        // 1. 校验装饰是否存在
        DressConfig dressConfig = dressConfigMapper.selectById(did);
        if (dressConfig == null || dressConfig.getStatus() != 1) {
            throw new BusinessException(ErrorCode.RESOURCE_NOT_FOUND, "装扮不存在或已下架");
        }
        return dressConfig.getRequiredDiamond();
    }

    // DressServiceImpl.java
    @Transactional
    @Override
    public void updateDressStatus(DressUpdateDTO request) {
        String userId = request.getUserId();
        Integer dressId = request.getDressId();
        Boolean isUsing = request.getIsUsing();

        // 1. 校验用户是否拥有该装扮
        UserDress userDress = userDressMapper.selectOne(new QueryWrapper<UserDress>().eq("user_id", userId).eq("dress_id", dressId).eq("status", 1));
        if (userDress == null) {
            throw new BusinessException(ErrorCode.RESOURCE_NOT_FOUND, "未拥有该装扮");
        }

        // 2. 获取装扮类型
        DressConfig dressConfig = dressConfigMapper.selectById(dressId);
        if (dressConfig == null) {
            throw new BusinessException(ErrorCode.RESOURCE_NOT_FOUND, "装扮配置不存在");
        }

        // 3. 若选中，需先取消同类型的其他装扮（优化版）
        if (isUsing) {
            // 使用子查询确保类型安全
            LambdaUpdateWrapper<UserDress> updateWrapper = new LambdaUpdateWrapper<UserDress>().eq(UserDress::getUserId, userId).inSql(UserDress::getDressId, "SELECT id FROM dress_config WHERE type = '" + dressConfig.getType() + "'").set(UserDress::getIsUsing, false);

            userDressMapper.update(null, updateWrapper);
        }

        // 4. 更新当前装扮状态
        userDress.setIsUsing(isUsing ? 1 : 0);
        userDressMapper.updateById(userDress);
    }

}
