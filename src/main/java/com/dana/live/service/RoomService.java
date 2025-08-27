package com.dana.live.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dana.live.dto.LabelDTO;
import com.dana.live.entity.RoomMic;
import com.dana.live.entity.RoomNotice;
import com.dana.live.entity.RoomUser;
import com.dana.live.entity.User;
import com.dana.live.response.RoomListResponse;
import com.dana.live.vo.*;

import java.util.List;

public interface RoomService {

    String isUserInRoom(String userId);

    /**
     * 离开房间
     */
    void leaveRoom(String ruid);

    /**
     * 获取房间麦位列表
     */
    List<RoomMic> getRoomMicList(String roomId);

    /**
     * 从黑名单移除用户
     */
    boolean removeFromBlacklist(String rid, String toUid, String type);

    /**
     * 更新房间公告
     */
    boolean updateRoomNotice(Long userId, Long noticeId, String content, Integer type);

    /**
     * 用户心跳
     */
    boolean heartbeat(String ruid, String uid, String mic);

    boolean addAdmin(String rid, String tuid);

    boolean removeAdmin(String rid, String tuid);

    List<RoomNotice> getRoomNotices(Long roomId);

    boolean addRoomNotice(Long userId, String roomId, String content, Integer type);

    boolean deleteRoomNotice(Long userId, Long noticeId);

    boolean updateRoomTitle(Long userId, String roomId, String title);

    boolean updateRoomCover(Long userId, String roomId, String coverImg);

    boolean updateRoomBackground(Long userId, String roomId, String backgroundImg);

    String getChannelKey(Long userId, Long roomId);

    List<RoomUser> getOnlineTopUserList(Long roomId, int i);

    void sendSocketMsg(String rid, String uri, String body);

    boolean saveLog(Long userId, String roomId, String logType, String content);

    List<User> searchRoomUser(String roomId, String keyword, Integer pageSize, Integer pageNum);

    List<User> searchRoomFans(String roomId, String keyword, Integer pageSize, Integer pageNum);

    boolean shareRoomToIm(Long userId, String roomId, Integer platform);

    Boolean createLive(String labelId, String title, String desc, String freeSeat);

    boolean closeLive();

    InRoomEntity inRoom(String userId, String from);

    RoomPropertyEntity getRoomProperty(String ruid);

    List<MicVo> getWheatBlockade(String rid);

    boolean wheatBlockadeSave(String rid, String bid, String status);

    Page<BlackListVo> getRoomBlacklist(String rid, Integer page, Integer pageSize);

    List<RoomUserVo> getForbidChatUserList(String ruid);

    boolean setRoomProperty(String ruid, String val, String key);

    boolean modifyTitle(String rid, String title);

    List<RoomBackgroundEntity> getBackgroundList();

    boolean setBackground(String ruid, String backgroundId);

    Page<RoomUserVo> getAdminList(String rid, Integer page, Integer pageSize);

    OnlineListRankUserEntity getOnlineUserByRank(String rid);

    RoomOnlineMainModel getOnlineUserByTime(String ruid, String score);

    boolean delForbidUser(String ruid, String tuid);

    boolean checkRoomPwd(String rid, String pwd);

    boolean setPoster(String ruid, String poster);

    RoomMicLabel getWheatLabel();

    boolean saveWheatLabel(String rid, String status, String style_id, String msg);

    boolean isLive();

    List<LabelDTO> getLabelList();

    RoomListResponse getRoomList(int page, String act, String labelId);

    RoomListResponse searchRoom(int page, int pageSize, String key);

    /**
     * 获取所有聊天室（分页）
     */
    RoomListResponse getAllChatRooms(int page, int pageSize, String status, String roomType);

    /**
     * 获取热门聊天室
     */
    RoomListResponse getHotChatRooms(int page, int pageSize);

    /**
     * 获取推荐聊天室
     */
    RoomListResponse getRecommendChatRooms(int page, int pageSize);

    /**
     * 根据状态获取聊天室
     */
    RoomListResponse getChatRoomsByStatus(int page, int pageSize, Integer liveStatus);
}
