package com.dana.live.service.impl;

import com.dana.live.mapper.PostMapper;
import com.dana.live.service.PostService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class PostServiceImpl implements PostService {

    @Autowired
    private PostMapper postMapper;

    @Override
    public int countByUserId(String userId) {
        // 统计用户发布的有效作品数（status=1）
        return postMapper.countValidByUserId(userId);
    }
}