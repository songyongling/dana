package com.dana.live.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dana.live.common.Result;
import com.dana.live.dto.LabelDTO;
import com.dana.live.entity.RoomMic;
import com.dana.live.entity.RoomNotice;
import com.dana.live.entity.RoomUser;
import com.dana.live.response.RoomListResponse;
import com.dana.live.service.RoomService;
import com.dana.live.vo.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/v1/room/action")
public class RoomActionController {
    @Autowired
    private RoomService roomService;

    /**
     * 是否在房间
     */
    @GetMapping("/checkInRoom")
    public Result<String> checkInRoom(@RequestParam(value = "uid") String userId) {
        String roomId = roomService.isUserInRoom(userId);
        return Result.success(roomId);
    }

    /**
     * 房间开播
     */
    @PostMapping("/createLive")
    public Result<Boolean> createLive(@RequestParam(value = "labelId") String labelId,
                                      @RequestParam(value = "title") String title,
                                      @RequestParam(value = "desc") String desc,
                                      @RequestParam(value = "freeSeat") String freeSeat) {
        Boolean isSuccess = roomService.createLive(labelId, title, desc, freeSeat);
        return Result.success(isSuccess);
    }

    /**
     * 关播
     */
    @PostMapping("/closeLive")
    public Result<Boolean> closeLive() {
        boolean result = roomService.closeLive();
        return Result.success(result);
    }

    /**
     * 进入房间
     */
    @PostMapping("/inRoom")
    public Result<InRoomEntity> inRoom(@RequestParam(value = "ruid") String userId,
                                       @RequestParam(value = "from", required = false) String from) {
        InRoomEntity room = roomService.inRoom(userId, from);
        if (room == null) {
            return Result.error("房间不存在");
        }
        return Result.success(room);
    }

    /**
     * 离开房间
     */
    @PostMapping("/leaveRoom")
    public Result<?> leaveRoom(@RequestParam(value = "ruid") String ruid) {
        roomService.leaveRoom(ruid);
        return Result.success();
    }

    /**
     * 获取房间属性
     */
    @GetMapping("/getRoomProperty")
    public Result<RoomPropertyEntity> getRoomProperty(@RequestParam(value = "ruid") String ruid) {
        RoomPropertyEntity room = roomService.getRoomProperty(ruid);
        return Result.success(room);
    }

    /**
     * 获取房间麦位列表
     */
    @GetMapping("/micList")
    public Result<List<RoomMic>> micList(@RequestParam(value = "rid") String rid) {
        List<RoomMic> micList = roomService.getRoomMicList(rid);
        return Result.success(micList);
    }

    /**
     * 麦位封锁列表
     */
    @GetMapping("/wheatBlockade")
    public Result<List<MicVo>> wheatBlockade(@RequestParam(value = "ruid") String rid) {
        List<MicVo> list = roomService.getWheatBlockade(rid);
        return Result.success(list);
    }

    /**
     * 麦位封锁操作
     */
    @PostMapping("/wheatBlockadeSave")
    public Result<Boolean> wheatBlockadeSave(@RequestParam(value = "rid") String rid,
                                             @RequestParam("bid") String bid,
                                             @RequestParam("status") String status) {
        boolean result = roomService.wheatBlockadeSave(rid, bid, status);
        return Result.success(result);
    }

    /**
     * 房间黑名单列表
     */
    @GetMapping("/lockInRoomList")
    public Result<Page<BlackListVo>> lockInRoomList(@RequestParam(value = "rid") String rid,
                                                    @RequestParam(value = "page") Integer page,
                                                    @RequestParam(value = "pageSize") Integer pageSize) {
        Page<BlackListVo> list = roomService.getRoomBlacklist(rid, page, pageSize);
        return Result.success(list);
    }

    /**
     * 房间黑名单移除
     */
    @PostMapping("/unlockInRoom")
    public Result<Boolean> unlockInRoom(@RequestParam(value = "rid") String rid,
                                        @RequestParam(value = "toUid") String toUid,
                                        @RequestParam(value = "type") String type) {
        boolean result = roomService.removeFromBlacklist(rid, toUid, type);
        return Result.success(result);
    }

    /**
     * 获取房间禁言列表
     */
    @GetMapping("/getForbidChatUserList")
    public Result<List<RoomUserVo>> getForbidChatUserList(@RequestParam(value = "ruid") String rid) {
        List<RoomUserVo> list = roomService.getForbidChatUserList(rid);
        return Result.success(list);
    }

    /**
     * 设置房间属性
     */
    @PostMapping("/setRoomProperty")
    public Result<Boolean> setRoomProperty(@RequestParam(value = "ruid") String ruid,
                                           @RequestParam(value = "val") String val,
                                           @RequestParam(value = "key") String key) {
        boolean result = roomService.setRoomProperty(ruid, val, key);
        return Result.success(result);
    }

    /**
     * 修改房间标题
     */
    @PostMapping("/modifyTitle")
    public Result<Boolean> modifyTitle(@RequestParam(value = "roomId") String rid,
                                       @RequestParam(value = "title") String title) {
        boolean result = roomService.modifyTitle(rid, title);
        return Result.success(result);
    }

    /**
     * 获取房间背景列表
     */
    @GetMapping("/getBackgroundSettings")
    public Result<List<RoomBackgroundEntity>> getBackgroundList() {
        List<RoomBackgroundEntity> list = roomService.getBackgroundList();
        return Result.success(list);
    }

    /**
     * 设置房间背景
     */
    @PostMapping("/setBackground")
    public Result<Boolean> setBackground(@RequestParam(value = "ruid") String ruid,
                                         @RequestParam(value = "backgroundId") String backgroundId) {
        boolean result = roomService.setBackground(ruid, backgroundId);
        return Result.success(result);
    }

    /**
     * 房间管理员列表
     */
    @GetMapping("/adminList")
    public Result<Page<RoomUserVo>> adminList(@RequestParam(value = "rid") String rid,
                                              @RequestParam(value = "page") Integer page,
                                              @RequestParam(value = "pageSize") Integer pageSize) {
        Page<RoomUserVo> list = roomService.getAdminList(rid, page, pageSize);
        return Result.success(list);
    }

    /**
     * 房间管理添加
     */
    @PostMapping("/adminAdd")
    public Result<Boolean> adminAdd(@RequestParam(value = "rid") String rid,
                                    @RequestParam(value = "tuid") String tuid) {
        boolean result = roomService.addAdmin(rid, tuid);
        return Result.success(result);
    }

    /**
     * 房间管理删除
     */
    @PostMapping("/adminDel")
    public Result<Boolean> adminDel(@RequestParam(value = "rid") String rid,
                                    @RequestParam(value = "tuid") String tuid) {
        boolean result = roomService.removeAdmin(rid, tuid);
        return Result.success(result);
    }

    /**
     * 发送socket消息
     */
    @PostMapping("/sendmsg")
    public Result<?> sendSocketMsg(@RequestParam(value = "rid") String rid,
                                   @RequestParam(value = "uri") String uri,
                                   @RequestParam(value = "body") String body) {
        roomService.sendSocketMsg(rid, uri, body);
        return Result.success();
    }

    /**
     * 房间心跳
     */
    @PostMapping("/heartbeat")
    public Result<Boolean> heartbeat(@RequestParam(value = "ruid") String ruid,
                                     @RequestParam(value = "uid") String uid,
                                     @RequestParam(value = "mic", required = false) String mic) {
        boolean result = roomService.heartbeat(ruid, uid, mic);
        return Result.success(result);
    }

    /**
     * 保存日志
     */
    @PostMapping("/saveLog")
    public Result<Boolean> saveLog(@RequestParam(value = "userId") Long userId,
                                   @RequestParam(value = "rid") String rid,
                                   @RequestParam(value = "logType") String logType,
                                   @RequestParam(value = "content") String content) {
        boolean result = roomService.saveLog(userId, rid, logType, content);
        return Result.success(result);
    }

    /**
     * 获取房间在线观众榜单
     */
    @GetMapping("/topUser")
    public Result<OnlineListRankUserEntity> onlineUserByRank(@RequestParam(value = "ruid") String ruid) {
        OnlineListRankUserEntity list = roomService.getOnlineUserByRank(ruid);
        return Result.success(list);
    }

    /**
     * 获取房间在线观众时间
     */
    @GetMapping("/onlineUser")
    public Result<RoomOnlineMainModel> onlineUserByTime(@RequestParam(value = "ruid") String ruid,
                                                        @RequestParam(value = "score") String score) {
        RoomOnlineMainModel model = roomService.getOnlineUserByTime(ruid, score);
        return Result.success(model);
    }

    /**
     * 获取房间在线前五用户
     */
    @GetMapping("/onlineTop5User")
    public Result<List<RoomUser>> onlineTop5User(@RequestParam(value = "rid") Long rid) {
        List<RoomUser> list = roomService.getOnlineTopUserList(rid, 5);
        return Result.success(list);
    }

    /**
     * 移除禁言用户
     */
    @PostMapping("/delForbidUser")
    public Result<Boolean> delForbidUser(@RequestParam(value = "ruid") String ruid,
                                         @RequestParam(value = "tuid") String tuid) {
        boolean result = roomService.delForbidUser(ruid, tuid);
        return Result.success(result);
    }

    /**
     * 校验房间密码
     */
    @PostMapping("/checkRoomPwd")
    public Result<Boolean> checkRoomPwd(@RequestParam(value = "ruid") String ruid,
                                        @RequestParam(value = "pwd") String pwd) {
        boolean result = roomService.checkRoomPwd(ruid, pwd);
        return Result.success(result);
    }

    /**
     * 设置房间海报
     */
    @PostMapping("/setPoster")
    public Result<Boolean> setPoster(@RequestParam(value = "ruid") String ruid,
                                     @RequestParam(value = "poster") String poster) {
        boolean result = roomService.setPoster(ruid, poster);
        return Result.success(result);
    }

    /**
     * 获取麦位标签
     */
    @GetMapping("/wheatLabel")
    public Result<RoomMicLabel> wheatLabel() {
        RoomMicLabel roomMicLabel = roomService.getWheatLabel();
        return Result.success(roomMicLabel);
    }

    /**
     * 编辑麦位标签
     */
    @PostMapping("/wheatLabelSave")
    public Result<Boolean> wheatLabelSave(@RequestParam(value = "rid") String rid,
                                          @RequestParam(value = "status") String status,
                                          @RequestParam(value = "style_id") String style_id,
                                          @RequestParam(value = "msg") String msg) {
        boolean result = roomService.saveWheatLabel(rid, status, style_id, msg);
        return Result.success(result);
    }

    /**
     * 房间公告列表
     */
    @GetMapping("/noticeList")
    public Result<List<RoomNotice>> noticeList(@RequestParam(value = "rid") Long rid) {
        List<RoomNotice> list = roomService.getRoomNotices(rid);
        return Result.success(list);
    }

    /**
     * 添加公告
     */
    @PostMapping("/addNotice")
    public Result<Boolean> addNotice(@RequestParam(value = "userId") Long userId,
                                     @RequestParam(value = "rid") String rid,
                                     @RequestParam(value = "content") String content,
                                     @RequestParam(value = "type") Integer type) {
        boolean result = roomService.addRoomNotice(userId, rid, content, type);
        return Result.success(result);
    }

    /**
     * 修改公告
     */
    @PostMapping("/updateNotice")
    public Result<Boolean> updateNotice(@RequestParam(value = "userId") Long userId,
                                        @RequestParam(value = "noticeId") Long noticeId,
                                        @RequestParam(value = "content") String content,
                                        @RequestParam(value = "type") Integer type) {
        boolean result = roomService.updateRoomNotice(userId, noticeId, content, type);
        return Result.success(result);
    }

    /**
     * 删除公告
     */
    @PostMapping("/deleteNotice")
    public Result<Boolean> deleteNotice(@RequestParam(value = "userId") Long userId,
                                        @RequestParam(value = "noticeId") Long noticeId) {
        boolean result = roomService.deleteRoomNotice(userId, noticeId);
        return Result.success(result);
    }

    /**
     * 房间是否开播
     */
    @GetMapping("/isLive")
    public Result<Map<String, Object>> isLive() {
        boolean isLive = roomService.isLive();
        Map<String, Object> result = new HashMap<>();
        result.put("isLive", isLive);
        return Result.success(result);
    }

    /**
     * 获取房间标签列表
     */
    @GetMapping("/labelList")
    public Result<List<LabelDTO>> getLabelList() {
        return Result.success(roomService.getLabelList());
    }

    /**
     * 获取房间列表
     */
    @GetMapping("/roomList")
    public Result<RoomListResponse> getRoomList(@RequestParam(value = "page") int page,
                                                @RequestParam(value = "act") String act,
                                                @RequestParam(value = "labelId") String labelId) {
        return Result.success(roomService.getRoomList(page, act, labelId));
    }

    /**
     * 搜索房间
     */
    @GetMapping("/searchRoom")
    public Result<RoomListResponse> searchRoom(@RequestParam(value = "page") int page,
                                                  @RequestParam(value = "pageSize") int pageSize,
                                                  @RequestParam(value = "key") String key) {
        return Result.success(roomService.searchRoom(page, pageSize, key));
    }

    /**
     * 获取所有聊天室（分页）
     */
    @GetMapping("/getAllChatRooms")
    public Result<RoomListResponse> getAllChatRooms(
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "pageSize", defaultValue = "20") int pageSize,
            @RequestParam(value = "status", required = false) String status,
            @RequestParam(value = "roomType", required = false) String roomType) {
        return Result.success(roomService.getAllChatRooms(page, pageSize, status, roomType));
    }

    /**
     * 获取热门聊天室
     */
    @GetMapping("/getHotChatRooms")
    public Result<RoomListResponse> getHotChatRooms(
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "pageSize", defaultValue = "20") int pageSize) {
        return Result.success(roomService.getHotChatRooms(page, pageSize));
    }

    /**
     * 获取推荐聊天室
     */
    @GetMapping("/getRecommendChatRooms")
    public Result<RoomListResponse> getRecommendChatRooms(
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "pageSize", defaultValue = "20") int pageSize) {
        return Result.success(roomService.getRecommendChatRooms(page, pageSize));
    }

    /**
     * 根据直播状态获取聊天室
     */
    @GetMapping("/getChatRoomsByStatus")
    public Result<RoomListResponse> getChatRoomsByStatus(
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "pageSize", defaultValue = "20") int pageSize,
            @RequestParam(value = "liveStatus", required = false) Integer liveStatus) {
        return Result.success(roomService.getChatRoomsByStatus(page, pageSize, liveStatus));
    }
}
