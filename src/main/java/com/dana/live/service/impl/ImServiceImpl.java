package com.dana.live.service.impl;

import cn.hutool.http.HttpResponse;
import cn.hutool.http.HttpUtil;
import com.alibaba.fastjson.JSONObject;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.entity.*;
import com.dana.live.mapper.*;
import com.dana.live.service.ImService;
import com.dana.live.utils.UserUtils;
import com.tencentyun.TLSSigAPIv2;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;

@Service
public class ImServiceImpl implements ImService {

    @Autowired
    private ImUserMapper imUserMapper;

    @Autowired
    private RoomMapper roomMapper;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private RoomUserMapper roomUserMapper;

    @Autowired
    private PublicChatSettingMapper publicChatSettingMapper;

    @Value("${tencent.im.sdkAppId}")
    private String sdkAppId;

    @Value("${tencent.im.secretKey}")
    private String secretKey;

    @Value("${tencent.im.domain}")
    private String domain;

    @Value("${tencent.im.expire}")
    private Long expire;

    @Override
    public String generateImUserSig() {
        Long userId = UserUtils.getCurrentUserId();
        ImUser imUser = imUserMapper.selectByUserId(userId);
        if (imUser == null) {
            throw new BusinessException(ErrorCode.BUSINESS_ERROR, "IM用户不存在");
        }

        TLSSigAPIv2 api = new TLSSigAPIv2(Long.parseLong(sdkAppId), secretKey);
        return api.genUserSig(imUser.getImUserId(), 60 * 60 * 24 * 30); // 30天有效期
    }

    @Override
    public ImUser initImUser(Long userId, String nickname, String avatar, Integer gender) {
        // 1. 生成UserSig
        TLSSigAPIv2 api = new TLSSigAPIv2(Long.parseLong(sdkAppId), secretKey);
        String imUserId = "user_" + userId;
        ImUser imUser = imUserMapper.selectByImUserId(imUserId);
        if (imUser == null) {
            String actionStatus = createIMUser(nickname, avatar, api, imUserId);
            if ("OK".equals(actionStatus)) {
                imUser = new ImUser();
                imUser.setImUserId(imUserId);
                imUser.setUserId(userId);
                imUser.setStatus(1);
                imUser.setAvatar(avatar);
                imUser.setNickname(nickname);
                imUser.setGender(gender);
                imUser.setImUserSig(api.genUserSig(imUserId, expire));
                imUser.setCreateTime(new Date());
                imUserMapper.insert(imUser);
            } else {
                throw new RuntimeException("创建IM用户失败");
            }
        } else {
            imUser.setImUserId(nickname);
            imUser.setAvatar(avatar);
            imUser.setUserId(userId);
            imUser.setGender(gender);
            imUser.setStatus(1);
            imUser.setImUserSig(api.genUserSig(imUserId, expire));
            imUser.setUpdateTime(new Date());
            imUserMapper.updateById(imUser);
        }
        return imUser;
    }

    @Override
    public Room initRoom(String roomId, Long userId, String type, String name) {
        // 1. 生成UserSig
        TLSSigAPIv2 api = new TLSSigAPIv2(Long.parseLong(sdkAppId), secretKey);
        String imUserId = "user_" + userId;
        Room room = roomMapper.selectById(roomId);
        if (room == null) {
            String actionStatus = createGroup(api, imUserId, type, name);
            if ("OK".equals(actionStatus)) {
                User user = userMapper.selectById(userId);
                room = new Room();
                room.setId(roomId);
                room.setUserId(userId);
                room.setRoomName(name);
                room.setUserName(user.getUsername());
                room.setRoomType(convertType(type));
                room.setStatus(0);
                room.setCreateTime(new Date());
                room.setUpdateTime(new Date());
                room.setRoomNum(roomId);
                room.setTitle("");
                roomMapper.insert(room);

                RoomUser roomUser = roomUserMapper.selectOne(new QueryWrapper<RoomUser>().eq("room_id", roomId).eq("user_id", userId));
                if (roomUser != null) {
                    return room;
                }
                roomUser = new RoomUser();
                roomUser.setUserId(userId);
                roomUser.setRoomId(roomId);
                roomUser.setStatus(0);
                roomUser.setRole("OWNER");
                roomUserMapper.insert(roomUser);

            } else {
                throw new RuntimeException("创建IM群组失败");
            }
        }
        return room;

    }

    private Integer convertType(String roomType) {
        if ("Public".equals(roomType)) {
            return 1;
        } else if ("Private".equals(roomType)) {
            return 2;
        } else if ("ChatRoom".equals(roomType)) {
            return 3;
        } else if ("AVChatRoom".equals(roomType)) {
            return 4;
        } else if ("Community".equals(roomType)) {
            return 5;
        } else {
            return 0;
        }
    }

    private String createIMUser(String nickname, String avatar, TLSSigAPIv2 api, String imUserId) {
        String userSig = api.genUserSig("administrator", 60 * 60 * 24 * 30);
        // 2. 构建请求参数
        JSONObject requestBody = new JSONObject();
        requestBody.put("UserID", imUserId);
        requestBody.put("Nick", nickname);
        requestBody.put("FaceUrl", avatar);

        String url = String.format("%s/v4/im_open_login_svc/account_import?sdkappid=%s&identifier=administrator&usersig=%s&random=%d&contenttype=json",
                "https://" + domain, sdkAppId, userSig, System.currentTimeMillis());


        HttpResponse execute = HttpUtil.createPost(url).body(requestBody.toJSONString()).execute();
        String body = execute.body();
        JSONObject jsonObject = JSONObject.parseObject(body);
        return jsonObject.getString("ActionStatus");
    }

    private String createGroup(TLSSigAPIv2 api, String imUserId, String type, String name) {
        String userSig = api.genUserSig("administrator", 60 * 60 * 24 * 30);
        // 2. 构建请求参数
        JSONObject requestBody = new JSONObject();
        requestBody.put("Owner_Account", imUserId);
        requestBody.put("Type", type);
        requestBody.put("Name", name);

        String url = String.format("%s/v4/group_open_http_svc/create_group?sdkappid=%s&identifier=administrator&usersig=%s&random=%d&contenttype=json",
                "https://" + domain, sdkAppId, userSig, System.currentTimeMillis());


        HttpResponse execute = HttpUtil.createPost(url).body(requestBody.toJSONString()).execute();
        String body = execute.body();
        JSONObject jsonObject = JSONObject.parseObject(body);
        return jsonObject.getString("ActionStatus");

    }

    @Override
    @Transactional
    public PublicChatSetting enablePublicChat(Long userId, Boolean enable) {
        PublicChatSetting setting = publicChatSettingMapper.selectByUserId(userId);
        if (setting == null) {
            setting = new PublicChatSetting();
            setting.setUserId(userId);
            setting.setIsEnabled(enable ? 1 : 0);
            publicChatSettingMapper.insert(setting);
        } else {
            setting.setIsEnabled(enable ? 1 : 0);
            publicChatSettingMapper.updateById(setting);
        }
        return setting;
    }
}