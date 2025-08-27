package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.entity.ReportReason;
import com.dana.live.entity.UserReport;
import com.dana.live.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/complaint")
public class ReportController {

    @Autowired
    private ReportService reportService;

    /**
     * 获取举报原因列表
     */
    @GetMapping("/getReasonList")
    public Result<List<ReportReason>> getReportList() {
        return Result.success(reportService.getReportReasonList());
    }

    /**
     * 提交举报
     */
    @PostMapping("/add")
    public Result<String> addReport(@RequestBody UserReport report) {
        reportService.addReport(report);
        return Result.success("举报提交成功");
    }
}
