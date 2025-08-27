package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.entity.RedEnvelopeReceive;
import com.dana.live.service.RedEnvelopeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.math.BigDecimal;

@RestController
@RequestMapping("/api/v1/props/diamond")
public class RedEnvelopeController {

    @Autowired
    private RedEnvelopeService redEnvelopeService;

    /**
     * 发送单个红包
     */
    @PostMapping("/sendRedEnvelopeSingle")
    public Result<String> sendRedEnvelope(
            @RequestParam("senderId") Long senderId,
            @RequestParam("amount") BigDecimal amount,
            @RequestParam("quantity") Integer quantity,
            @RequestParam("type") Integer type) {

        return Result.success(redEnvelopeService.sendRedEnvelope(senderId, amount, quantity, type));
    }

    /**
     * 领取单个红包
     */
    @PostMapping("/receiveRedEnvelopeSingle")
    public RedEnvelopeReceive receiveRedEnvelope(
            @RequestParam("envelopeId") String envelopeId,
            @RequestParam("receiverId") Long receiverId) {

        return redEnvelopeService.receiveRedEnvelope(envelopeId, receiverId);
    }
}
