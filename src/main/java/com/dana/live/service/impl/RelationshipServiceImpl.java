package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dana.live.dto.RelationshipDTO;
import com.dana.live.entity.User;
import com.dana.live.entity.UserRelationship;
import com.dana.live.mapper.UserMapper;
import com.dana.live.mapper.UserRelationshipMapper;
import com.dana.live.service.RelationshipService;
import com.dana.live.vo.ContractListVO;
import com.dana.live.vo.OppositeListVO;
import com.dana.live.vo.UserInfoVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class RelationshipServiceImpl implements RelationshipService {

    @Autowired
    private UserRelationshipMapper relationshipMapper;

    @Autowired
    private UserMapper userMapper;

    @Override
    public ContractListVO getMyRelationshipLists(String userId, String type, Integer page, Integer size) {
        // 1. 分页查询契约关系（有效状态）
        Page<UserRelationship> queryPage = new Page<>(page, size);
        LambdaQueryWrapper<UserRelationship> queryWrapper = Wrappers.lambdaQuery(UserRelationship.class)
                .eq(UserRelationship::getStatus, 1) // 仅查询有效契约
                .and(wrapper -> wrapper
                        .eq(UserRelationship::getUserId, userId) // 当前用户是发起方
                        .or()
                        .eq(UserRelationship::getTargetUserId, userId) // 当前用户是接收方
                );

        // 2. 按类型筛选（可选）
        if (StringUtils.isNotBlank(type)) {
            queryWrapper.eq(UserRelationship::getType, type);
        }

        // 3. 按建立时间倒序
        queryWrapper.orderByDesc(UserRelationship::getCreateTime);

        // 4. 执行查询
        Page<UserRelationship> relationshipPage = relationshipMapper.selectPage(queryPage, queryWrapper);

        // 5. 转换为DTO（关联对方用户信息）
        IPage<RelationshipDTO> dtoPage = relationshipPage.convert(relationship -> {
            RelationshipDTO dto = new RelationshipDTO();
            dto.setContractId(relationship.getId());
            dto.setType(relationship.getType());
            dto.setContractName(relationship.getContractName());

            // 格式化时间
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            dto.setCreateTime(sdf.format(relationship.getCreateTime()));
            if (relationship.getExpireTime() != null) {
                dto.setExpireTime(sdf.format(relationship.getExpireTime()));
                // 判断是否过期
                dto.setIsExpired(new Date().after(relationship.getExpireTime()));
            } else {
                dto.setIsExpired(false); // 永久契约
            }

            // 6. 关联对方用户信息（区分当前用户是发起方还是接收方）
            Long targetUserId = relationship.getUserId().equals(Long.valueOf(userId))
                    ? relationship.getTargetUserId()
                    : relationship.getUserId();
            dto.setTargetUserId(targetUserId.toString());

            User targetUser = userMapper.selectById(targetUserId);
            if (targetUser != null) {
                dto.setTargetUsername(targetUser.getUsername());
                dto.setTargetAvatar(targetUser.getAvatar());
            }

            return dto;
        });

        // 7. 构建ContractListVO响应对象
        ContractListVO contractListVO = new ContractListVO();
        
        // 8. 设置对方用户列表
        List<OppositeListVO> oppositeLists = dtoPage.getRecords().stream().map(dto -> {
            OppositeListVO oppositeVO = new OppositeListVO();
            oppositeVO.setUid(dto.getTargetUserId());
            oppositeVO.setNickname(dto.getTargetUsername());
            oppositeVO.setHeadImg(dto.getTargetAvatar());
            oppositeVO.setType(dto.getType());
            
            // 设置类型显示格式
            String typeFormat = formatRelationshipType(dto.getType());
            oppositeVO.setTypeFormat(typeFormat);
            
            // 从UserRelationship中获取亲密度相关信息
            UserRelationship relationship = relationshipMapper.selectById(dto.getContractId());
            if (relationship != null) {
                oppositeVO.setIntimacy(relationship.getIntimacy() != null ? 
                    relationship.getIntimacy().toString() : "0");
                // 这里可以根据亲密度计算下一级所需亲密度和差值
                // 简单示例，具体逻辑根据业务需求实现
                oppositeVO.setNextIntimacy("100");
                oppositeVO.setDiffIntimacy("50");
            }
            
            return oppositeVO;
        }).collect(Collectors.toList());
        contractListVO.setOppositeLists(oppositeLists);
        
        // 9. 设置当前用户信息
        User currentUser = userMapper.selectById(userId);
        if (currentUser != null) {
            UserInfoVO userInfo = new UserInfoVO();
            userInfo.setId(currentUser.getId().toString());
            userInfo.setNickname(currentUser.getUsername());
            userInfo.setAvatarUrl(currentUser.getAvatar());
            userInfo.setFollowerCount((long) currentUser.getFollowerCount());
            userInfo.setFollowingCount((long) currentUser.getFollowCount());
            contractListVO.setUserInfo(userInfo);
        }
        
        // 10. 设置其他关系相关信息
        contractListVO.setUnbindCoin("50"); // 解绑所需金币数，可从配置中获取
        contractListVO.setMaxSeat("5");     // 最大座位数，可从配置中获取
        contractListVO.setBindNum(String.valueOf(oppositeLists.size())); // 已绑定数量
        contractListVO.setLockNum("0");     // 锁定数量
        
        // 设置关系描述
        String relationshipDesc = "契约关系";
        if (StringUtils.isNotBlank(type)) {
            relationshipDesc = formatRelationshipType(type) + "关系";
        }
        contractListVO.setRelationshipDesc(relationshipDesc);
        
        return contractListVO;
    }
    
    /**
     * 格式化契约关系类型为显示格式
     * @param type 契约类型
     * @return 格式化的显示文本
     */
    private String formatRelationshipType(String type) {
        if (type == null) {
            return "未知";
        }
        
        switch (type) {
            case "LOVER":
                return "情侣";
            case "PARTNER":
                return "搭档";
            case "MENTOR":
                return "师徒";
            default:
                return type;
        }
    }
}
