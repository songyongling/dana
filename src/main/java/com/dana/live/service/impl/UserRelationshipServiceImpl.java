package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.dana.live.entity.UserRelationship;
import com.dana.live.entity.UserRelationshipConfig;
import com.dana.live.entity.RelationshipApply;
import com.dana.live.entity.User;
import com.dana.live.mapper.UserRelationshipConfigMapper;
import com.dana.live.mapper.UserRelationshipMapper;
import com.dana.live.mapper.RelationshipApplyMapper;
import com.dana.live.mapper.UserMapper;
import com.dana.live.request.BindRelationshipRequest;
import com.dana.live.request.RejectBindRelationshipRequest;
import com.dana.live.request.UnBindRelationshipRequest;
import com.dana.live.service.UserRelationshipService;
import com.dana.live.vo.ContractVO;
import com.dana.live.vo.RelationshipApplyInfoVO;
import com.dana.live.vo.UserRelationVO;
import com.dana.live.vo.UserRelationshipConfigVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;
import java.util.concurrent.TimeUnit;

@Service
public class UserRelationshipServiceImpl implements UserRelationshipService {

    @Autowired
    private UserRelationshipConfigMapper configMapper;

    @Autowired
    private UserRelationshipMapper userRelationshipMapper;

    @Autowired
    private RelationshipApplyMapper relationshipApplyMapper;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private RedisTemplate<String, Object> redisTemplate;

    @Override
    public UserRelationshipConfigVO getRelationshipConfig(String userId) {
        UserRelationshipConfig config = configMapper.selectOne(
                new QueryWrapper<UserRelationshipConfig>().eq("user_id", userId)
        );

        // 默认配置
        if (config == null) {
            config = new UserRelationshipConfig();
            config.setUserId(Long.valueOf(userId));
            config.setAllowFollow(1);
            config.setShowFollowList(1);
            config.setShowFollowerList(1);
            configMapper.insert(config);
        }

        UserRelationshipConfigVO vo = new UserRelationshipConfigVO();
        vo.setConfig(config);

        return vo;
    }

    @Override
    public void setRelationshipConfig(UserRelationshipConfig config) {
        if (configMapper.update(config,
                new UpdateWrapper<UserRelationshipConfig>().eq("user_id", config.getUserId())) == 0) {
            // 记录不存在时插入
            configMapper.insert(config);
        }
    }

    @Override
    public List<UserRelationVO> getRelationshipRank(String userId, Integer limit) {
        // 查询亲密度最高的用户（示例：假设存在intimacy字段）
        List<UserRelationVO> rankList = userRelationshipMapper.selectRelationshipRank(userId, limit);

        // 补充当前用户与这些用户的关系状态
        for (UserRelationVO vo : rankList) {
            vo.setIsFollowing(checkFollowing(userId, vo.getUserId()));
            vo.setIsFollowedBy(checkFollowing(vo.getUserId(), userId));
            vo.setIsBlocked(checkBlocked(userId, vo.getUserId()));
        }

        return rankList;
    }

    @Override
    public RelationshipApplyInfoVO getRelationshipApplyInfo(String userId) {
        // 查询待处理的关系申请
        QueryWrapper<RelationshipApply> wrapper = new QueryWrapper<>();
        wrapper.eq("target_id", userId).eq("status", 0);
        RelationshipApply apply = relationshipApplyMapper.selectOne(wrapper);
        if (apply == null) return null;
        RelationshipApplyInfoVO vo = new RelationshipApplyInfoVO();
        vo.setId(String.valueOf(apply.getId()));
        vo.setFromUid(String.valueOf(apply.getApplicantId()));
        vo.setToUid(String.valueOf(apply.getTargetId()));
        vo.setStatus(apply.getStatus() == 0 ? "待处理" : apply.getStatus() == 1 ? "已同意" : "已拒绝");
        vo.setApplyTime(apply.getCreateTime() != null ? apply.getCreateTime().getTime() : null);
        // 查询用户昵称头像
        User fromUser = userMapper.selectById(apply.getApplicantId());
        if (fromUser != null) {
            vo.setFromNickname(fromUser.getUsername());
            vo.setFromHeadImg(fromUser.getAvatar());
        }
        User toUser = userMapper.selectById(apply.getTargetId());
        if (toUser != null) {
            vo.setToNickname(toUser.getUsername());
            vo.setToHeadImg(toUser.getAvatar());
        }
        return vo;
    }

    @Override
    public boolean bindRelationship(BindRelationshipRequest request) {
        // 通过申请ID绑定关系
        if (request == null || request.getId() == null) return false;
        RelationshipApply apply = relationshipApplyMapper.selectById(request.getId());
        if (apply == null || apply.getStatus() != 0) return false;
        // 更新申请状态为同意
        apply.setStatus(1);
        relationshipApplyMapper.updateById(apply);
        // 新增关系
        UserRelationship rel = new UserRelationship();
        rel.setUserId(apply.getApplicantId());
        rel.setTargetUserId(apply.getTargetId());
        rel.setType(apply.getType() == 1 ? "LOVER" : "FRIEND");
        rel.setStatus(1);
        rel.setCreateTime(new java.util.Date());
        rel.setUpdateTime(new java.util.Date());
        userRelationshipMapper.insert(rel);
        return true;
    }

    @Override
    public boolean unBindRelationship(UnBindRelationshipRequest request) {
        if (request == null || request.getUid() == null || request.getOppositeUid() == null) return false;
        QueryWrapper<UserRelationship> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", request.getUid()).eq("target_user_id", request.getOppositeUid()).eq("status", 1);
        UserRelationship rel = userRelationshipMapper.selectOne(wrapper);
        if (rel == null) return false;
        rel.setStatus(0);
        rel.setUpdateTime(new java.util.Date());
        userRelationshipMapper.updateById(rel);
        return true;
    }

    @Override
    public boolean checkUnlockRelationship(String userId) {
        // 检查用户是否有可用关系位（如未达到上限即为已解锁）
        QueryWrapper<UserRelationship> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", userId).eq("status", 1);
        int count = (userRelationshipMapper.selectCount(wrapper)).intValue();
        // 假设上限为5
        return count < 5;
    }

    @Override
    public boolean rejectBindRelationship(RejectBindRelationshipRequest request) {
        if (request == null || request.getId() == null) return false;
        RelationshipApply apply = relationshipApplyMapper.selectById(request.getId());
        if (apply == null || apply.getStatus() != 0) return false;
        apply.setStatus(2);
        relationshipApplyMapper.updateById(apply);
        return true;
    }

    @Override
    public List<ContractVO> unlockRelationshipSeat(String userId) {
        // 查询当前用户所有有效关系，组装ContractVO
        QueryWrapper<UserRelationship> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", userId).eq("status", 1);
        List<UserRelationship> relList = userRelationshipMapper.selectList(wrapper);
        if (relList == null || relList.isEmpty()) return Collections.emptyList();
        List<ContractVO> voList = new java.util.ArrayList<>();
        for (UserRelationship rel : relList) {
            ContractVO vo = new ContractVO();
            vo.setUid(rel.getTargetUserId().toString());
            vo.setType(rel.getType());
            vo.setLevel(rel.getIntimacy() != null ? String.valueOf(rel.getIntimacy()) : "0");
            vo.setDesc(rel.getContractName());
            // 查询对方用户信息
            User user = userMapper.selectById(rel.getTargetUserId());
            if (user != null) {
                vo.setNickname(user.getUsername());
                vo.setHeadImg(user.getAvatar());
                vo.setSex(user.getStatus() != null ? String.valueOf(user.getStatus()) : "0");
            }
            voList.add(vo);
        }
        return voList;
    }

    /**
     * 检查用户是否关注目标用户
     */
    private Boolean checkFollowing(String userId, String targetUserId) {
        if (userId == null || targetUserId == null || userId.equals(targetUserId)) {
            return false;
        }

        // 先从缓存中查询
        String cacheKey = "relationship:following:" + userId + ":" + targetUserId;
        Boolean isFollowing = (Boolean) redisTemplate.opsForValue().get(cacheKey);

        if (isFollowing != null) {
            return isFollowing;
        }

        // 缓存未命中，查询数据库
        UserRelationship relationship = userRelationshipMapper.selectOne(
                new QueryWrapper<UserRelationship>()
                        .eq("user_id", userId)
                        .eq("target_user_id", targetUserId)
                        .eq("type", 1) // 关注类型
                        .eq("status", 1) // 有效状态
        );

        isFollowing = (relationship != null);

        // 存入缓存（有效期1小时）
        redisTemplate.opsForValue().set(cacheKey, isFollowing, 1, TimeUnit.HOURS);

        return isFollowing;
    }

    /**
     * 检查用户是否屏蔽目标用户
     */
    private Boolean checkBlocked(String userId, String targetUserId) {
        if (userId == null || targetUserId == null || userId.equals(targetUserId)) {
            return false;
        }

        // 先从缓存中查询
        String cacheKey = "relationship:blocked:" + userId + ":" + targetUserId;
        Boolean isBlocked = (Boolean) redisTemplate.opsForValue().get(cacheKey);

        if (isBlocked != null) {
            return isBlocked;
        }

        // 缓存未命中，查询数据库
        UserRelationship relationship = userRelationshipMapper.selectOne(
                new QueryWrapper<UserRelationship>()
                        .eq("user_id", userId)
                        .eq("target_user_id", targetUserId)
                        .eq("type", 2) // 屏蔽类型
                        .eq("status", 1) // 有效状态
        );

        isBlocked = (relationship != null);

        // 存入缓存（有效期1小时）
        redisTemplate.opsForValue().set(cacheKey, isBlocked, 1, TimeUnit.HOURS);

        return isBlocked;
    }
}
