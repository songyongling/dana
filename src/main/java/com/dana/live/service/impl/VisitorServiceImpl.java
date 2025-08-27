package com.dana.live.service.impl;

import com.dana.live.mapper.VisitorRecordMapper;
import com.dana.live.service.VisitorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class VisitorServiceImpl implements VisitorService {

    @Autowired
    private VisitorRecordMapper visitorRecordMapper;

    @Override
    public int countVisitors(String userId) {
        return visitorRecordMapper.countUniqueVisitors(userId);
    }
}
