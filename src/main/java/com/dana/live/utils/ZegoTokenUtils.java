package com.dana.live.utils;

import org.json.simple.JSONObject;

public class ZegoTokenUtils {
    public static String generateToken(long appId, String serverSecret, String roomId, String userId, int expire) {
        try {
            JSONObject payloadData = new JSONObject();
            payloadData.put("room_id", roomId); // 房间id，限制用户只能登录特定房间，必输。
            JSONObject privilege = new JSONObject();
            //登录房间权限 TokenServerAssistant.PrivilegeEnable 代表允许，TokenServerAssistant.PrivilegeDisable 代表不允许
            //此处代表允许登录房间
            privilege.put(TokenServerAssistant.PrivilegeKeyLogin, TokenServerAssistant.PrivilegeEnable);

            //是否允许推流 TokenServerAssistant.PrivilegeEnable 代表允许，TokenServerAssistant.PrivilegeDisable 代表不允许
            //此处代表不允许推流
            privilege.put(TokenServerAssistant.PrivilegeKeyPublish, TokenServerAssistant.PrivilegeDisable);
            payloadData.put("privilege", privilege); // 必输，登录房间、推流两个权限位必须赋值其中一个或两个。
            payloadData.put("stream_id_list", null); // 流列表，非必输
            String payload = payloadData.toJSONString();

            TokenServerAssistant.VERBOSE = false;    // 调试时，置为 true, 可在控制台输出更多信息；正式运行时，最好置为 false
            TokenServerAssistant.TokenInfo token = TokenServerAssistant.generateToken04(appId,  userId, serverSecret, expire, payload);
            return token.data;
        } catch (Exception e) {
            throw new RuntimeException("Zego token failed.", e);
        }
    }
}
