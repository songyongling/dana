package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.MomentService;
import com.dana.live.vo.RoomAgoraTokenEntity;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/momentsmessage/zego")
public class MomentController {

    @Autowired
    private MomentService momentService;

    @GetMapping("/getToken")
    public Result<RoomAgoraTokenEntity> getToken(@RequestParam("rid") String rid) {
        return Result.success(momentService.getToken(rid));
    }


}
