package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.dana.live.common.SnowflakeIdGenerator;
import com.dana.live.entity.User;
import com.dana.live.entity.UserExt;
import com.dana.live.mapper.UserExtMapper;
import com.dana.live.mapper.UserMapper;
import com.dana.live.security.services.UserDetailsImpl;
import com.dana.live.service.UserExtService;
import com.dana.live.vo.ExtUserVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Service
public class UserExtServiceImpl implements UserExtService {
    private static final Logger logger = LoggerFactory.getLogger(UserExtServiceImpl.class);

    private static final String KEY_FORBID_FOLLOW = "forbid_follow";
    private static final String KEY_JUST_FRIEND_CHAT = "just_friend_chat";

    @Autowired
    private UserExtMapper userExtMapper;

    @Autowired
    private UserMapper userMapper;

    @Autowired(required = false)
    private SnowflakeIdGenerator idGenerator;

    /**
     * 获取当前登录用户ID
     */
    private Long getCurrentUserId() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication != null && authentication.getPrincipal() instanceof UserDetailsImpl) {
            UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
            return userDetails.getId();
        }
        return null;
    }

    @Override
    public boolean updateUserExt(String key, String value) {
        // 1. 从当前登录用户获取uid
        Long userId = getCurrentUserId();
        if (userId == null) {
            logger.error("更新用户扩展信息失败: 未获取到当前用户ID");
            return false;
        }

        // 2. 获取用户信息确认用户存在
        User user = userMapper.selectById(userId);
        if (user == null) {
            logger.error("更新用户扩展信息失败: 用户不存在, userId={}", userId);
            return false;
        }

        // 3. 查询用户现有扩展信息
        UserExt userExt = userExtMapper.selectByUserId(userId);
        Date now = new Date();

        try {
            // 4. 根据key更新对应字段
            if (userExt != null) {
                // 已有扩展信息记录，执行更新
                LambdaUpdateWrapper<UserExt> updateWrapper = new LambdaUpdateWrapper<>();
                updateWrapper.eq(UserExt::getUserId, userId);

                switch (key) {
                    case "signature":
                        updateWrapper.set(UserExt::getSignature, value);
                        break;
                    case "interests":
                        updateWrapper.set(UserExt::getInterests, value);
                        break;
                    case "allow_stranger_msg":
                        updateWrapper.set(UserExt::getAllowStrangerMsg, Integer.parseInt(value));
                        break;
                    case KEY_FORBID_FOLLOW:
                        // 对于禁止关注这类特殊字段，可以存储在其他表中
                        // 这里简化处理，可以扩展实现
                        logger.info("更新禁止关注状态: userId={}, value={}", userId, value);
                        break;
                    case KEY_JUST_FRIEND_CHAT:
                        // 仅好友私聊设置
                        int allowStranger = "1".equals(value) ? 0 : 1;
                        updateWrapper.set(UserExt::getAllowStrangerMsg, allowStranger);
                        break;
                    default:
                        logger.warn("不支持的扩展信息key: {}", key);
                        return false;
                }

                updateWrapper.set(UserExt::getUpdateTime, now);
                return userExtMapper.update(null, updateWrapper) > 0;
            } else {
                // 无扩展信息记录，执行插入
                UserExt newUserExt = new UserExt();
                newUserExt.setId(String.valueOf(idGenerator.nextId()));
                newUserExt.setUserId(userId);
                newUserExt.setCreateTime(now);
                newUserExt.setUpdateTime(now);

                // 设置初始值
                newUserExt.setAllowStrangerMsg(1); // 默认允许陌生人私信

                // 根据key设置对应字段
                switch (key) {
                    case "signature":
                        newUserExt.setSignature(value);
                        break;
                    case "interests":
                        newUserExt.setInterests(value);
                        break;
                    case "allow_stranger_msg":
                        newUserExt.setAllowStrangerMsg(Integer.parseInt(value));
                        break;
                    case KEY_JUST_FRIEND_CHAT:
                        // 仅好友私聊设置
                        int allowStranger = "1".equals(value) ? 0 : 1;
                        newUserExt.setAllowStrangerMsg(allowStranger);
                        break;
                    case KEY_FORBID_FOLLOW:
                        // 对于禁止关注这类特殊字段，可以存储在其他表中
                        // 这里简化处理，可以扩展实现
                        logger.info("设置禁止关注状态: userId={}, value={}", userId, value);
                        break;
                    default:
                        logger.warn("不支持的扩展信息key: {}", key);
                        return false;
                }

                return userExtMapper.insert(newUserExt) > 0;
            }
        } catch (Exception e) {
            logger.error("更新用户扩展信息异常: userId={}, key={}, value={}, error={}",
                    userId, key, value, e.getMessage(), e);
            return false;
        }
    }

    @Override
    public List<ExtUserVO> getAllUserExt(String uid) {
        // 1. 查询指定uid的所有扩展信息
        List<ExtUserVO> result = new ArrayList<>();
        if (!StringUtils.hasText(uid)) {
            return result;
        }

        try {
            UserExt userExt = userExtMapper.selectByUserId(Long.valueOf(uid));
            if (userExt == null) {
                return result;
            }

            // 2. 转换为VO返回
            // 个性签名
            if (StringUtils.hasText(userExt.getSignature())) {
                ExtUserVO signatureVO = new ExtUserVO();
                signatureVO.setUid(uid);
                signatureVO.setKey("signature");
                signatureVO.setValue(userExt.getSignature());
                signatureVO.setCreatedAt(userExt.getCreateTime().getTime());
                signatureVO.setUpdatedAt(userExt.getUpdateTime().getTime());
                result.add(signatureVO);
            }

            // 兴趣标签
            if (StringUtils.hasText(userExt.getInterests())) {
                ExtUserVO interestsVO = new ExtUserVO();
                interestsVO.setUid(uid);
                interestsVO.setKey("interests");
                interestsVO.setValue(userExt.getInterests());
                interestsVO.setCreatedAt(userExt.getCreateTime().getTime());
                interestsVO.setUpdatedAt(userExt.getUpdateTime().getTime());
                result.add(interestsVO);
            }

            // 是否允许陌生人私信
            ExtUserVO allowStrangerMsgVO = new ExtUserVO();
            allowStrangerMsgVO.setUid(uid);
            allowStrangerMsgVO.setKey("allow_stranger_msg");
            allowStrangerMsgVO.setValue(userExt.getAllowStrangerMsg() != null ?
                    userExt.getAllowStrangerMsg().toString() : "1");
            allowStrangerMsgVO.setCreatedAt(userExt.getCreateTime().getTime());
            allowStrangerMsgVO.setUpdatedAt(userExt.getUpdateTime().getTime());
            result.add(allowStrangerMsgVO);

            // 仅好友私聊（根据是否允许陌生人私信判断）
            ExtUserVO justFriendChatVO = new ExtUserVO();
            justFriendChatVO.setUid(uid);
            justFriendChatVO.setKey(KEY_JUST_FRIEND_CHAT);
            justFriendChatVO.setValue(userExt.getAllowStrangerMsg() != null &&
                    userExt.getAllowStrangerMsg() == 0 ? "1" : "0");
            justFriendChatVO.setCreatedAt(userExt.getCreateTime().getTime());
            justFriendChatVO.setUpdatedAt(userExt.getUpdateTime().getTime());
            result.add(justFriendChatVO);

            // 禁止关注（此处可以从特定表或扩展字段获取，这里简化返回固定值）
            ExtUserVO forbidFollowVO = new ExtUserVO();
            forbidFollowVO.setUid(uid);
            forbidFollowVO.setKey(KEY_FORBID_FOLLOW);
            forbidFollowVO.setValue("0"); // 默认不禁止
            forbidFollowVO.setCreatedAt(userExt.getCreateTime().getTime());
            forbidFollowVO.setUpdatedAt(userExt.getUpdateTime().getTime());
            result.add(forbidFollowVO);

        } catch (Exception e) {
            logger.error("获取用户扩展信息异常: uid={}, error={}", uid, e.getMessage(), e);
        }

        return result;
    }

    @Override
    public boolean checkForbidFollow(String uid) {
        // 如果不存在用户，不允许关注
        if (!StringUtils.hasText(uid)) {
            return true;
        }

        try {
            // 1. 查询用户是否存在
            User user = userMapper.selectById(uid);
            if (user == null) {
                logger.warn("检查禁止关注: 用户不存在, uid={}", uid);
                return true;
            }

            // 2. 检查用户是否为私密账号（私密账号可能需要申请才能关注）
            if (user.getIsPrivate() != null && user.getIsPrivate() == 1) {
                logger.debug("用户是私密账号，可能需要申请才能关注: uid={}", uid);
                // 这里可以根据具体业务决定返回true还是false
            }

            // 3. 查询用户是否设置了禁止关注
            // 这里可以扩展实现，例如查询专门的禁止关注表
            // 简化处理，默认不禁止关注

            // 4. 也可以查询当前用户是否被对方拉黑，拉黑的话不能关注
            // 需要获取当前用户ID，然后查询黑名单表
            Long currentUserId = getCurrentUserId();
            if (currentUserId != null) {
                // 查询黑名单表，如果当前用户被目标用户拉黑，则禁止关注
                // 这里需要根据实际的黑名单表结构来实现
                // 简化处理，返回false表示不禁止关注
            }

            return false; // 默认不禁止关注

        } catch (Exception e) {
            logger.error("检查禁止关注异常: uid={}, error={}", uid, e.getMessage(), e);
            return false; // 发生异常时，默认不禁止关注
        }
    }
}





