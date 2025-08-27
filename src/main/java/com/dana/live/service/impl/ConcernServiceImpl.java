package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.FollowActionLog;
import com.dana.live.entity.GiftRecord;
import com.dana.live.entity.UserRelationship;
import com.dana.live.entity.VisitorRecord;
import com.dana.live.mapper.FollowActionLogMapper;
import com.dana.live.mapper.GiftRecordMapper;
import com.dana.live.mapper.UserRelationshipMapper;
import com.dana.live.mapper.VisitorRecordMapper;
import com.dana.live.service.ConcernService;
import com.dana.live.utils.UserUtils;
import com.dana.live.vo.RelationListVO;
import com.dana.live.vo.UserInfoCountVO;
import com.dana.live.vo.UserNumVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
@Slf4j
public class ConcernServiceImpl implements ConcernService {

    @Autowired
    private UserRelationshipMapper userRelationshipMapper;

    @Autowired
    private FollowActionLogMapper followActionLogMapper;

    @Autowired
    private VisitorRecordMapper visitorRecordMapper;

    @Autowired
    private GiftRecordMapper giftRecordMapper;


    @Override
    public int countFollowing(String userId) {
        return userRelationshipMapper.selectCount(new QueryWrapper<UserRelationship>()
                .eq("user_id", userId)
                .eq("status", 1)).intValue();
    }

    @Override
    public int countFans(String userId) {
        return userRelationshipMapper.selectCount(new QueryWrapper<UserRelationship>()
                .eq("target_user_id", userId)
                .eq("status", 1)).intValue();
    }

    @Override
    public boolean isFollowing(String userId, String targetUserId) {
        return userRelationshipMapper.selectCount(new QueryWrapper<UserRelationship>()
                .eq("user_id", userId)
                .eq("target_user_id", targetUserId)
                .eq("status", 1)) > 0;
    }

    @Override
    public boolean visitorAdd(String tuid) {
        Long visitorId = UserUtils.getCurrentUserId();
        if (visitorId == null || tuid == null) {
            return false;
        }
        // 检查是否已有记录
        QueryWrapper<VisitorRecord> query = new QueryWrapper<>();
        query.eq("visitor_id", visitorId).eq("target_user_id", tuid);
        VisitorRecord record = visitorRecordMapper.selectOne(query);
        Date now = new Date();
        if (record == null) {
            // 新增
            record = new VisitorRecord();
            record.setId(java.util.UUID.randomUUID().toString().replace("-", ""));
            record.setVisitorId(visitorId.toString());
            record.setTargetUserId(tuid);
            record.setVisitTime(now);
            record.setUpdateTime(now);
            record.setStatus(1);
            return visitorRecordMapper.insert(record) > 0;
        } else {
            // 更新最新访问时间
            record.setUpdateTime(now);
            return visitorRecordMapper.updateById(record) > 0;
        }
    }

    @Override
    @Transactional
    public void followUid(String toUid, String status) {
        // status: "1"=关注, "0"=取消关注
        Long userId = UserUtils.getCurrentUserId();
        int actionType = "1".equals(status) ? 1 : 0;
        // 关注/取消关注
        if (actionType == 1) {
            UserRelationship rel = userRelationshipMapper.selectOne(new QueryWrapper<UserRelationship>()
                    .eq("user_id", userId)
                    .eq("target_user_id", toUid));
            if (rel == null) {
                rel = new UserRelationship();
                rel.setUserId(userId);
                rel.setTargetUserId(Long.valueOf(toUid));
                rel.setStatus(1);
                rel.setCreateTime(new Date());
                rel.setUpdateTime(new Date());
                rel.setType("PARTNER");
                userRelationshipMapper.insert(rel);
            } else {
                rel.setStatus(1);
                rel.setUpdateTime(new Date());
                userRelationshipMapper.updateById(rel);
            }
        } else {
            UserRelationship rel = userRelationshipMapper.selectOne(new QueryWrapper<UserRelationship>()
                    .eq("user_id", userId)
                    .eq("target_user_id", toUid));
            if (rel != null) {
                rel.setStatus(0);
                rel.setUpdateTime(new Date());
                userRelationshipMapper.updateById(rel);
            }
        }
        // 记录关注操作日志
        FollowActionLog log = new FollowActionLog();
        log.setUserId(userId);
        log.setTargetUserId(toUid);
        log.setActionType(actionType);
        log.setCreateTime(new Date());
        followActionLogMapper.insert(log);
    }

    @Override
    public UserNumVO getMineInfoCount() {
        String userId = "当前登录用户ID"; // 实际应从上下文获取
        UserNumVO vo = new UserNumVO();
        vo.setConcern(countFollowing(userId));
        vo.setFans(countFans(userId));
        vo.setVisitor(0); // 访客数可扩展
        vo.setFriends(0); // 好友数可扩展
        return vo;
    }

    @Override
    public UserInfoCountVO getUserProfileCount(String uid) {
        UserInfoCountVO vo = new UserInfoCountVO();

        // 粉丝数
        vo.setFans(countFans(uid));

        // 访客数
        int visitorCount = visitorRecordMapper.selectCount(
                new QueryWrapper<VisitorRecord>().eq("target_user_id", uid).eq("status", 1)
        ).intValue();
        vo.setVisitor(visitorCount);

        // 送出礼物数: 统计 gift_record 表中 sender_id = uid 的记录的 count 字段总和
        int sendNum = giftRecordMapper.selectSendGiftTotal(uid);
        vo.setSend(sendNum);

        // 收到礼物数: 统计 gift_record 表中 receiver_id = uid 的记录的 count 字段总和
        int receiveNum = giftRecordMapper.selectReceivedGiftTotal(uid);
        vo.setRecived(receiveNum);
        return vo;
    }

    @Override
    public RelationListVO getRelationList(String type, Integer page, String keyword) {
        Long userId = UserUtils.getCurrentUserId();
        int pageSize = 20;
        int offset = (page != null && page > 0) ? (page - 1) * pageSize : 0;
        QueryWrapper<UserRelationship> query = new QueryWrapper<>();
        if ("following".equals(type)) {
            query.eq("user_id", userId).eq("status", 1);
        } else if ("fans".equals(type)) {
            query.eq("target_user_id", userId).eq("status", 1);
        }
        if (keyword != null && !keyword.isEmpty()) {
            // 这里假设User表有username字段
            // 实际应做子查询或join
        }
        query.last("limit " + pageSize + " offset " + offset);
        List<UserRelationship> rels = userRelationshipMapper.selectList(query);
        RelationListVO vo = new RelationListVO();
        vo.setTotal(Integer.valueOf(userRelationshipMapper.selectCount(query).intValue()));
        List<RelationListVO.RelationItemVO> list = new java.util.ArrayList<>();
        for (UserRelationship rel : rels) {
            RelationListVO.RelationItemVO item = new RelationListVO.RelationItemVO();
            item.setUid("following".equals(type) ? rel.getTargetUserId().toString() : rel.getUserId().toString());
            item.setNickname("");
            item.setAvatar("");
            item.setSex(null);
            item.setRelationType("following".equals(type) ? 1 : 2);
            list.add(item);
        }
        vo.setList(list);
        return vo;
    }
}
