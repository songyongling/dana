package com.dana.live.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dana.live.vo.RechargeRecordVO;
import com.dana.live.vo.UserWalletVO;

public interface UserWalletService {
    UserWalletVO getWalletInfo();

    Boolean exchangeDiamondToGold(String diamond);

    Page<RechargeRecordVO> getRechargeRecords(String status, String date, String type, Integer pageNum, Integer pageSize);
}
