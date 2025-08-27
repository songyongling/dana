package com.dana.live.service.impl;

import com.dana.live.entity.DanaConfig;
import com.dana.live.mapper.DanaConfigMapper;
import com.dana.live.service.SystemConfigService;
import com.dana.live.vo.DanaConfigVO;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class SystemConfigServiceImpl implements SystemConfigService {

    @Autowired
    private DanaConfigMapper danaConfigMapper;


    @Override
    public DanaConfigVO getPublicConfig() {
        DanaConfig config = danaConfigMapper.getConfig();
        if (config == null) {
            return null;
        }
        DanaConfigVO vo = new DanaConfigVO();
        BeanUtils.copyProperties(config, vo);
        return vo;
    }
}