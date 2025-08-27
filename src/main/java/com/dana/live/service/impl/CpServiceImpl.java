package com.dana.live.service.impl;

import com.dana.live.service.CpService;
import com.dana.live.vo.CpVO;
import org.springframework.stereotype.Service;
import com.dana.live.entity.UserRelationship;
import com.dana.live.entity.User;
import com.dana.live.mapper.UserRelationshipMapper;
import com.dana.live.mapper.UserMapper;
import org.springframework.beans.factory.annotation.Autowired;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;

@Service
public class CpServiceImpl implements CpService {

    @Autowired
    private UserRelationshipMapper userRelationshipMapper;
    @Autowired
    private UserMapper userMapper;

    @Override
    public CpVO getCpPage(Integer page) {
        // 这里只做简单分页，实际可根据需求调整
        int pageSize = 1; // 每页1个CP关系
        int offset = (page != null && page > 0) ? (page - 1) * pageSize : 0;
        QueryWrapper<UserRelationship> query = new QueryWrapper<>();
        query.eq("type", "LOVER").eq("status", 1).last("LIMIT "+offset+","+pageSize);
        UserRelationship cp = userRelationshipMapper.selectOne(query);
        if (cp == null) return null;
        CpVO vo = new CpVO();
        vo.setId(cp.getId());
        vo.setUid(cp.getUserId().toString());
        vo.setCpUid(cp.getTargetUserId().toString());
        vo.setCreateTime(cp.getCreateTime() != null ? cp.getCreateTime().getTime() : null);
        vo.setStatus(cp.getStatus());
        // 查询用户信息
        User user = userMapper.selectById(cp.getUserId());
        if (user != null) {
            vo.setNickname(user.getUsername());
            vo.setAvatar(user.getAvatar());
        }
        User cpUser = userMapper.selectById(cp.getTargetUserId());
        if (cpUser != null) {
            vo.setCpNickname(cpUser.getUsername());
            vo.setCpAvatar(cpUser.getAvatar());
        }
        return vo;
    }

    @Override
    public boolean cancelCp(String cpId) {
        if (cpId == null) return false;
        UpdateWrapper<UserRelationship> update = new UpdateWrapper<>();
        update.eq("id", cpId).eq("type", "LOVER").set("status", 0);
        int rows = userRelationshipMapper.update(null, update);
        return rows > 0;
    }
}