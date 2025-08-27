package com.dana.live.service;

import com.dana.live.vo.CpVO;

public interface CpService {
    CpVO getCpPage(Integer page);
    boolean cancelCp(String userId);
} 