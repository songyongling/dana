package com.dana.live.service.impl;

import com.dana.live.service.MomentService;
import com.dana.live.utils.UserUtils;
import com.dana.live.utils.ZegoTokenUtils;
import com.dana.live.vo.RoomAgoraTokenEntity;
import com.google.api.client.util.Value;
import org.springframework.stereotype.Service;

@Service
public class MomentServiceImpl implements MomentService {
    @Value("${zego.app.id}")
    private long appId;
    @Value("${zego.server.secret}")
    private String serverSecret;
    @Value("${zego.token.expire}")
    private int tokenExpire;

    @Override
    public RoomAgoraTokenEntity getToken(String rid) {
        // 优先用用户传参，否则用默认配置
        long useAppId = appId;
        String useSecret = serverSecret;

        String uid = String.valueOf(UserUtils.getCurrentUserId());
        String token = ZegoTokenUtils.generateToken(useAppId, useSecret, rid, uid, tokenExpire);

        RoomAgoraTokenEntity entity = new RoomAgoraTokenEntity();
        entity.setUid(uid);
        entity.setChannel(rid);
        entity.setToken(token);
        entity.setExpire(String.valueOf(tokenExpire));
        return entity;
    }
}
