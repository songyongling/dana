package com.dana.live.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.dana.live.entity.ReportReason;
import com.dana.live.entity.UserReport;
import com.dana.live.mapper.ReportReasonMapper;
import com.dana.live.mapper.UserReportMapper;
import com.dana.live.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
public class ReportServiceImpl extends ServiceImpl<UserReportMapper, UserReport> implements ReportService {

    @Autowired
    private ReportReasonMapper reportReasonMapper;

    @Override
    public List<ReportReason> getReportReasonList() {
        return reportReasonMapper.selectList(null);
    }

    @Override
    @Transactional
    public void addReport(UserReport report) {
        report.setStatus(1);
        report.setCreateTime(new Date());
        baseMapper.insert(report);

        // TODO: 发送举报通知或触发相关流程
    }

    @Override
    @Transactional
    public void processReport(Long reportId, Integer status, String handlerId) {
        UserReport report = baseMapper.selectById(reportId);
        if (report != null) {
            report.setStatus(status);
            report.setHandleTime(new Date());
            baseMapper.updateById(report);

            // TODO: 根据处理结果执行不同操作
        }
    }
}
