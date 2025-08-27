package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.ReportReason;
import com.dana.live.entity.UserReport;

import java.util.List;

public interface ReportService extends IService<UserReport> {
    List<ReportReason> getReportReasonList();
    void addReport(UserReport report);
    void processReport(Long reportId, Integer status, String handlerId);
}
