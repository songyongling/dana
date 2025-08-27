package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dana.live.dto.LabelDTO;
import com.dana.live.dto.RoomDTO;
import com.dana.live.entity.*;
import com.dana.live.mapper.*;
import com.dana.live.response.RoomListResponse;
import com.dana.live.service.RoomService;
import com.dana.live.utils.UserUtils;
import com.dana.live.vo.*;
import com.google.common.collect.Lists;
import org.jetbrains.annotations.NotNull;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class RoomServiceImpl implements RoomService {

    @Autowired
    private RoomMapper roomMapper;

    @Autowired
    private RoomUserMapper roomUserMapper;

    @Autowired
    private RoomMicMapper roomMicMapper;

    @Autowired
    private RoomAdminMapper roomAdminMapper;

    @Autowired
    private RoomBanMapper roomBanMapper;

    @Autowired
    private RoomBlacklistMapper roomBlacklistMapper;

    @Autowired
    private RoomNoticeMapper roomNoticeMapper;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private RoomLogMapper roomLogMapper;

    @Autowired
    private RoomBackgroundMapper roomBackgroundMapper;

    @Autowired
    private RoomTagMapper roomTagMapper;

    @Autowired
    private UserRelationshipMapper userRelationshipMapper;

    @Autowired
    private UserWalletMapper userWalletMapper;

    @Autowired
    private McnMapper mcnMapper;

    @Autowired
    private UserWealthLevelMapper userWealthLevelMapper;

    @Autowired
    private UserNobleMapper userNobleMapper;

    @Autowired
    private UserMedalMapper userMedalMapper;

    @Autowired
    private MedalConfigMapper medalConfigMapper;

    @Autowired
    private UserTitleMapper userTitleMapper;

    @Autowired
    private UserDressMapper userDressMapper;

    @Autowired
    private GuildMemberMapper guildMemberMapper;

    @Autowired
    private GuildMapper guildMapper;

    @Autowired
    private TitleConfigMapper titleConfigMapper;

    @Autowired
    private DressConfigMapper dressConfigMapper;

    @Autowired
    private CountryMapper countryMapper;
    @Autowired
    private UserExtMapper userExtMapper;

    @Override
    public String isUserInRoom(String userId) {
        List<RoomUser> roomUser = roomUserMapper.selectList(new QueryWrapper<RoomUser>()
                .eq("user_id", Long.valueOf(userId))
                .eq("status", 1));
        if (roomUser.size() == 1) {
            return roomUser.get(0).getRoomId();
        } else if (roomUser.size() > 1) {
            return roomUser.get(0).getRoomId();
        } else {
            return "";
        }
    }

    @Override
    public void leaveRoom(String ruid) {
        RoomUser ru = roomUserMapper.selectOne(new QueryWrapper<RoomUser>()
                .eq("user_id", ruid)
                .eq("status", 1));
        if (ru == null) return;
        ru.setStatus(0);
        ru.setLeaveTime(new java.util.Date());
        roomUserMapper.updateById(ru);
    }

    @Override
    public List<RoomMic> getRoomMicList(String roomId) {
        return roomMicMapper.selectList(new QueryWrapper<RoomMic>()
                .eq("room_id", roomId));
    }

    @Override
    public boolean removeFromBlacklist(String rid, String toUid, String type) {
        Room room = roomMapper.getByUserId(Long.valueOf(rid));
        if (room == null) return false;
        String roomId = room.getId();
        Long userId = Long.valueOf(toUid);

        if ("1".equals(type)) {
            // 拉黑 toUid
            RoomBlacklist exist = roomBlacklistMapper.selectOne(
                    new QueryWrapper<RoomBlacklist>()
                            .eq("room_id", roomId)
                            .eq("user_id", userId)
            );
            if (exist != null) {
                // 已存在，不重复插入
                return true;
            }
            RoomBlacklist blacklist = new RoomBlacklist();
            blacklist.setRoomId(roomId);
            blacklist.setUserId(userId);
            blacklist.setCreateTime(new java.util.Date());
            return roomBlacklistMapper.insert(blacklist) > 0;
        } else if ("2".equals(type)) {
            // 移除拉黑
            int rows = roomBlacklistMapper.delete(
                    new QueryWrapper<RoomBlacklist>()
                            .eq("room_id", roomId)
                            .eq("user_id", userId)
            );
            return rows > 0;
        }
        return false;
    }

    @Override
    public boolean updateRoomNotice(Long userId, Long noticeId, String content, Integer type) {
        RoomNotice notice = roomNoticeMapper.selectById(noticeId);
        if (notice == null) return false;
        notice.setContent(content);
        notice.setUpdateTime(new java.util.Date());
        return roomNoticeMapper.updateById(notice) > 0;
    }

    @Override
    public boolean heartbeat(String ruid, String uid, String mic) {
        Room room = roomMapper.getByUserId(Long.valueOf(ruid));
        RoomUser ru = roomUserMapper.selectOne(new QueryWrapper<RoomUser>()
                .eq("room_id", room.getId())
                .eq("user_id", Long.valueOf(uid))
                .eq("status", 1));
        if (ru == null) return false;
        ru.setLastActiveTime(new java.util.Date());
        //TODO 麦位在这是干啥的？
        return roomUserMapper.updateById(ru) > 0;
    }

    @Override
    public boolean addAdmin(String rid, String tuid) {
        Room room = roomMapper.getByUserId(Long.valueOf(rid));
        RoomAdmin admin = new RoomAdmin();
        admin.setRoomId(room.getId());
        admin.setUserId(Long.valueOf(tuid));
        admin.setRoleType(1);
        admin.setSort(0);
        admin.setCreateTime(new java.util.Date());
        return roomAdminMapper.insert(admin) > 0;
    }

    @Override
    public boolean removeAdmin(String rid, String tuid) {
        Room room = roomMapper.getByUserId(Long.valueOf(rid));
        return roomAdminMapper.delete(new QueryWrapper<RoomAdmin>()
                .eq("room_id", room.getId())
                .eq("user_id", tuid)) > 0;
    }

    @Override
    public List<RoomNotice> getRoomNotices(Long roomId) {
        return roomNoticeMapper.selectList(new QueryWrapper<RoomNotice>()
                .eq("room_id", roomId)
                .orderByDesc("update_time"));
    }

    @Override
    public boolean addRoomNotice(Long userId, String roomId, String content, Integer type) {
        RoomNotice notice = new RoomNotice();
        notice.setRoomId(roomId);
        notice.setContent(content);
        notice.setUpdateTime(new java.util.Date());
        return roomNoticeMapper.insert(notice) > 0;
    }

    @Override
    public boolean deleteRoomNotice(Long userId, Long noticeId) {
        return roomNoticeMapper.deleteById(noticeId) > 0;
    }

    @Override
    public boolean updateRoomTitle(Long userId, String roomId, String title) {
        Room room = roomMapper.selectById(roomId);
        if (room == null) return false;
        room.setRoomName(title);
        room.setUpdateTime(new java.util.Date());
        return roomMapper.updateById(room) > 0;
    }

    @Override
    public boolean updateRoomCover(Long userId, String roomId, String coverImg) {
        Room room = roomMapper.selectById(roomId);
        if (room == null) return false;
        room.setCoverUrl(coverImg);
        room.setUpdateTime(new java.util.Date());
        return roomMapper.updateById(room) > 0;
    }

    @Override
    public boolean updateRoomBackground(Long userId, String roomId, String backgroundImg) {
        Room room = roomMapper.selectById(roomId);
        if (room == null) return false;
        room.setBackgroundUrl(backgroundImg);
        room.setUpdateTime(new java.util.Date());
        return roomMapper.updateById(room) > 0;
    }

    @Override
    public String getChannelKey(Long userId, Long roomId) {
        // 这里简单返回房间ID+用户ID的组合，实际可对接第三方IM/RTC服务
        return "channel_" + roomId + "_user_" + userId;
    }

    @Override
    public List<RoomUser> getOnlineTopUserList(Long roomId, int i) {
        // 查询在线用户，按最后活跃时间倒序，取前i个
        List<RoomUser> users = roomUserMapper.selectList(new QueryWrapper<RoomUser>()
                .eq("room_id", roomId)
                .eq("status", 1)
                .orderByDesc("last_active_time")
                .last("limit " + i));
        return users;
    }

    @Override
    public void sendSocketMsg(String rid, String uri, String body) {
        // 实际应对接WebSocket/IM服务，这里仅做日志记录
        RoomLog log = new RoomLog();
        log.setRoomId(rid);
        log.setUserId(UserUtils.getCurrentUserId());
        log.setLogType("socket_msg");
        log.setContent(body);
        log.setCreateTime(new java.util.Date());
        roomLogMapper.insert(log);
    }

    @Override
    public boolean saveLog(Long userId, String roomId, String logType, String content) {
        RoomLog log = new RoomLog();
        log.setRoomId(roomId);
        log.setUserId(userId);
        log.setLogType(logType);
        log.setContent(content);
        log.setCreateTime(new java.util.Date());
        return roomLogMapper.insert(log) > 0;
    }

    @Override
    public List<User> searchRoomUser(String roomId, String keyword, Integer pageSize, Integer pageNum) {
        // 只查本房间在线用户，用户名模糊匹配
        List<RoomUser> roomUsers = roomUserMapper.selectList(new QueryWrapper<RoomUser>()
                .eq("room_id", roomId)
                .eq("status", 1));
        if (roomUsers.isEmpty()) return java.util.Collections.emptyList();
        List<Long> userIds = roomUsers.stream().map(ru -> Long.valueOf(ru.getUserId())).collect(java.util.stream.Collectors.toList());
        QueryWrapper<User> userQuery = new QueryWrapper<>();
        userQuery.in("id", userIds);
        if (keyword != null && !keyword.isEmpty()) {
            userQuery.like("username", keyword);
        }
        userQuery.last("limit " + pageSize + " offset " + ((pageNum - 1) * pageSize));
        return userMapper.selectList(userQuery);
    }

    @Override
    public List<User> searchRoomFans(String roomId, String keyword, Integer pageSize, Integer pageNum) {
        // 假设粉丝即为关注房主的用户
        Room room = roomMapper.selectById(roomId);
        if (room == null) return java.util.Collections.emptyList();
        // 这里假设User表有follower_count字段，实际应有粉丝关系表
        QueryWrapper<User> userQuery = new QueryWrapper<>();
        if (keyword != null && !keyword.isEmpty()) {
            userQuery.like("username", keyword);
        }
        userQuery.orderByDesc("follower_count");
        userQuery.last("limit " + pageSize + " offset " + ((pageNum - 1) * pageSize));
        return userMapper.selectList(userQuery);
    }

    @Override
    public boolean shareRoomToIm(Long userId, String roomId, Integer platform) {
        // 实际应对接IM服务，这里仅做日志记录
        RoomLog log = new RoomLog();
        log.setRoomId(roomId);
        log.setUserId(userId);
        log.setLogType("share_im");
        log.setContent("platform=" + platform);
        log.setCreateTime(new java.util.Date());
        roomLogMapper.insert(log);
        return true;
    }

    @Override
    public Boolean createLive(String labelId, String title, String desc, String freeSeat) {
        // 1. 获取当前登录用户ID
        Long userId = UserUtils.getCurrentUserId();

        // 2. 检查是否已有正在直播的房间
        Room existRoom = roomMapper.getByUserId(userId);
        if (existRoom != null && existRoom.getLiveStatus() == 1) {
            // 已有直播间，不能重复开播
            return false;
        }
        // 6. 其它初始化（如公告、麦位等，可根据业务补充）

        return true;
    }

    @Override
    public boolean closeLive() {
        Long userId = UserUtils.getCurrentUserId();
        Room room = roomMapper.getByUserId(userId);
        if (room == null) return false;
        room.setLiveStatus(2);
        room.setEndTime(new java.util.Date());
        return roomMapper.updateById(room) > 0;
    }

    @Override
    public InRoomEntity inRoom(String ruid, String from) {
        // 1. 查询房间主信息
        Room room = roomMapper.getByUserId(Long.valueOf(ruid));
        if (room == null) {
            return null;
        }

        // 2. 查询房主用户信息
        User owner = userMapper.selectById(room.getUserId());

        // 3. 查询当前登录用户信息
        Long currentUserId = UserUtils.getCurrentUserId();
        User currentUser = userMapper.selectById(currentUserId);

        // 4. 查询财富、钻石等
        UserWallet wallet = userWalletMapper.selectByUserId(room.getUserId());

        // 5. 查询房间成员、麦位、在线人数
        List<RoomUser> onlineUsers = roomUserMapper.selectOnlineByRoomId(ruid);
        List<RoomMic> soundList = roomMicMapper.selectByRoomId(ruid);

        // 6. 查询房间公告、背景、标签等
        List<RoomNotice> notices = roomNoticeMapper.selectByRoomId(ruid);

        // 7. 查询关系（是否关注、黑名单等）
        boolean isFollow = userRelationshipMapper.isFollow(currentUserId, room.getUserId());

        // 8. 查询MCN信息
        Mcn mcn = mcnMapper.selectByRoomId(ruid);

        // 9. 组装VO
        RoomInfoVO roomInfo = new RoomInfoVO();
        roomInfo.setUid(String.valueOf(room.getUserId()));
        roomInfo.setRid(room.getId());
        roomInfo.setNickname(owner != null ? owner.getUsername() : "");
        roomInfo.setAvatar(owner != null ? owner.getAvatar() : "");
        // ... 其它字段可根据需要补充

        UserInfoTO userInfoTO = new UserInfoTO();
        userInfoTO.setUid(currentUser != null ? String.valueOf(currentUser.getId()) : "");
        userInfoTO.setNickname(currentUser != null ? currentUser.getUsername() : "");
        userInfoTO.setAvatar(currentUser != null ? currentUser.getAvatar() : "");
        // 其它字段可补充

        // 麦上用户VO
        List<SoundUserVO> soundListVOList = new java.util.ArrayList<>();
        for (RoomMic mic : soundList) {
            SoundUserVO vo = new SoundUserVO();
            vo.setRid(mic.getRoomId());
            vo.setUid(mic.getUserId() != null ? String.valueOf(mic.getUserId()) : "");
            // ... 其它字段可补充
            soundListVOList.add(vo);
        }

        // 聊天消息、全局消息、头条、榜单、红包等可根据业务补充
        List<ChatMsgVO> chatMsgVOList = new java.util.ArrayList<>();
        List<GlobalMsgVO> globalMsgVOList = new java.util.ArrayList<>();
        HeadlineVO headlineVO = new HeadlineVO();
        List<TopUserVO> topUserVOList = new java.util.ArrayList<>();
        List<RedEnvelopeVO> redEnvelopeVOList = new java.util.ArrayList<>();
        Object billboardVO = null;
        Object bossInfoVO = null;
        McnVO mcnVO = new McnVO();
        if (mcn != null) {
            mcnVO.setMcnId(mcn.getId() != null ? String.valueOf(mcn.getId()) : "");
            mcnVO.setMcnName(mcn.getMcnName());
            mcnVO.setMcnCover(mcn.getMcnCover());
            mcnVO.setPresidentId(mcn.getPresidentId() != null ? String.valueOf(mcn.getPresidentId()) : "");
            mcnVO.setPresidentName(mcn.getPresidentName());
            mcnVO.setPresidentPic(mcn.getPresidentPic());
        }
        BeautyAccountInfoVO beautyAccountInfoVO = new BeautyAccountInfoVO();
        Object relationshipInfoVO = null;
        java.util.List<String> imgsList = new java.util.ArrayList<>();
        java.util.List<String> imgsSmallList = new java.util.ArrayList<>();
        java.util.List<String> tagsList = new java.util.ArrayList<>();

        InRoomEntity entity = new InRoomEntity();
        entity.setRoomInfo(roomInfo);
        entity.setUserInfo(userInfoTO);
        entity.setIsFollow(isFollow ? "1" : "0");
        entity.setBackground(room.getBackgroundUrl() != null ? room.getBackgroundUrl() : "");
        entity.setSoundList(soundListVOList);
        entity.setChatMsgList(chatMsgVOList);
        entity.setGlobalMsgList(globalMsgVOList);
        entity.setHeadline(headlineVO);
        entity.setTopUser(topUserVOList);
        entity.setHasPwd(room.getPassword() != null ? "1" : "0");
        entity.setRole("");
        entity.setP("");
        entity.setIsCloseChat("");
        entity.setFreeSeatSwitch("");
        entity.setBanUserSwitch("");
        entity.setWelcomeSwitch("");
        entity.setTipContent("网警提醒您：提倡绿色语音...");
        entity.setForbidDurations(java.util.Arrays.asList("300", "600", "1800"));
        entity.setRedEnvelope(redEnvelopeVOList);
        entity.setOnlineUserNum(String.valueOf(onlineUsers.size()));
        entity.setNobleUserNum("0");
        entity.setRoomType(room.getRoomType() != null ? String.valueOf(room.getRoomType()) : "");
        entity.setBillboard(billboardVO);
        entity.setBossInfo(bossInfoVO);
        entity.setMcn(mcnVO);
        entity.setPure("");
        entity.setBeautyAccountInfo(beautyAccountInfoVO);
        entity.setAuthType("");
        entity.setIsGuildMember("");
        entity.setShowRelationshipCard("");
        entity.setHiddenRelationship("");
        entity.setIsBlack("");
        entity.setImgs(imgsList);
        entity.setImgsSmall(imgsSmallList);
        entity.setTags(tagsList);
        entity.setAffiliatedGuildName("");
        entity.setRelationshipInfo(relationshipInfoVO);
        entity.setGiftHailTotalNum("");
        entity.setGiftHailCompleteNum("");
        entity.setIsConcern("");
        entity.setIsNewBie("");
        // ... 其他字段
        return entity;
    }

    @Override
    public RoomPropertyEntity getRoomProperty(String ruid) {
        // 1. 通过房主用户ID查找房间
        Room room = roomMapper.getByUserId(Long.valueOf(ruid));
        if (room == null) return null;

        RoomPropertyEntity entity = new RoomPropertyEntity();

        // 2. 查询房间公告（假设只取最新一条）
        RoomNotice notice = roomNoticeMapper.selectOne(
                new QueryWrapper<RoomNotice>()
                        .eq("room_id", room.getId())
                        .orderByDesc("update_time")
                        .last("limit 1")
        );
        entity.setRoom_notice(notice != null ? notice.getContent() : null);

        // 3. 欢迎语、欢迎消息、座位布局等（假设都在 Room 表，字段名需对应）
        entity.setWelcome_content(room.getWelcomeContent());
        entity.setWelcome_msg(room.getWelcomeMsg());
        entity.setPoster(room.getCoverUrl());
        entity.setPassword(room.getPassword());
        entity.setSeat_layout(room.getSeatLayout());

        return entity;
    }

    @Override
    public List<MicVo> getWheatBlockade(String rid) {
        // 查询被封锁的麦位
        Room room = roomMapper.getByUserId(Long.valueOf(rid));
        List<RoomMic> roomMics = roomMicMapper.selectByRoomId(room.getId());
        List<MicVo> micVos = Lists.newArrayList();
        roomMics.forEach(mic -> {
            MicVo micVo = new MicVo();
            micVo.setId(mic.getId().toString());
            micVo.setStatus(mic.getIsBlocked() == 1 ? "1" : "0");
        });
        return micVos;
    }

    @Override
    public boolean wheatBlockadeSave(String rid, String bid, String status) {
        RoomMic roomMic = roomMicMapper.selectById(Long.valueOf(bid));
        roomMic.setIsBlocked(Integer.valueOf(status));
        return roomMicMapper.updateById(roomMic) > 0;
    }

    @Override
    public Page<BlackListVo> getRoomBlacklist(String rid, Integer page, Integer pageSize) {
        // 1. 分页查询房间黑名单
        Page<RoomBlacklist> mpPage = new Page<>(page, pageSize);
        QueryWrapper<RoomBlacklist> query = new QueryWrapper<>();
        query.eq("room_id", rid);
        Page<RoomBlacklist> result = roomBlacklistMapper.selectPage(mpPage, query);

        // 2. 转换为 BlackListVo
        List<BlackListVo> voList = new java.util.ArrayList<>();
        for (RoomBlacklist rb : result.getRecords()) {
            BlackListVo vo = new BlackListVo();
            vo.setUid(rb.getUserId().toString());
            // 查询用户信息
            User user = userMapper.selectById(rb.getUserId());
            if (user != null) {
                vo.setNickName(user.getUsername());
                vo.setAvatar(user.getAvatar());
            }
            voList.add(vo);
        }

        // 3. 封装分页对象
        Page<BlackListVo> voPage = new Page<>(page, pageSize, result.getTotal());
        voPage.setRecords(voList);
        return voPage;
    }

    @Override
    public List<RoomUserVo> getForbidChatUserList(String ruid) {
        // 1. 通过房主用户ID查找房间
        Room room = roomMapper.getByUserId(Long.valueOf(ruid));
        if (room == null) return java.util.Collections.emptyList();
        String roomId = room.getId();
        // 2. 查询该房间所有禁言用户
        List<com.dana.live.entity.RoomBan> bans = roomBanMapper.selectList(new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<com.dana.live.entity.RoomBan>().eq("room_id", roomId));
        List<RoomUserVo> result = new java.util.ArrayList<>();
        for (com.dana.live.entity.RoomBan ban : bans) {
            RoomUserVo vo = new RoomUserVo();
            vo.setUid(ban.getUserId() != null ? ban.getUserId().toString() : null);
            // 查用户信息
            com.dana.live.entity.User user = userMapper.selectById(ban.getUserId());
            if (user != null) {
                vo.setNickname(user.getUsername());
                vo.setAvatar(user.getAvatar());
                vo.setSex(user.getSex() != null ? (user.getSex() == 1 ? "male" : user.getSex() == 2 ? "female" : "unknown") : "unknown");
            } else {
                vo.setNickname("");
                vo.setAvatar("");
                vo.setSex("unknown");
            }
            result.add(vo);
        }
        return result;
    }

    @Override
    public boolean setRoomProperty(String ruid, String val, String key) {
        Room room = roomMapper.getByUserId(Long.valueOf(ruid));
        if (room == null) return false;
        switch (key) {
            case "room_name":
                room.setRoomName(val);
                break;
            case "cover_url":
                room.setCoverUrl(val);
                break;
            case "background_url":
                room.setBackgroundUrl(val);
                break;
            case "tag_ids":
                room.setTagIds(val);
                break;
            default:
                return false;
        }
        room.setUpdateTime(new java.util.Date());
        return roomMapper.updateById(room) > 0;
    }

    @Override
    public boolean modifyTitle(String rid, String title) {
        Room room = roomMapper.selectById(rid);
        if (room == null) return false;
        room.setTitle(title);
        room.setUpdateTime(new java.util.Date());
        return roomMapper.updateById(room) > 0;
    }

    @Override
    public List<RoomBackgroundEntity> getBackgroundList() {
        // 查询所有可用背景
        List<RoomBackground> backgrounds = roomBackgroundMapper.getAvailableBackgrounds();
        List<RoomBackgroundEntity> result = new java.util.ArrayList<>();
        for (RoomBackground bg : backgrounds) {
            RoomBackgroundEntity vo = new RoomBackgroundEntity();
            vo.setId(bg.getId() != null ? bg.getId().intValue() : null);
            vo.setName(bg.getName());
            vo.setUrl(bg.getImageUrl());
            vo.setStartAt(bg.getStartAt());
            vo.setEndAt(bg.getEndAt());
            vo.setSort(bg.getSort());
            // 状态转换
            if (bg.getStatus() != null) {
                if (bg.getStatus() == 1) {
                    vo.setStatus("SHORT_VALID");
                } else if (bg.getStatus() == 0) {
                    vo.setStatus("INVALID");
                } else {
                    vo.setStatus("UNKNOWN");
                }
            } else {
                vo.setStatus("UNKNOWN");
            }
            result.add(vo);
        }
        return result;
    }

    @Override
    public boolean setBackground(String ruid, String backgroundId) {
        Room room = roomMapper.getByUserId(Long.valueOf(ruid));
        if (room == null) return false;
        RoomBackground bg = roomBackgroundMapper.selectById(backgroundId);
        if (bg == null) return false;
        room.setBackgroundUrl(bg.getImageUrl());
        room.setUpdateTime(new java.util.Date());
        return roomMapper.updateById(room) > 0;
    }

    @Override
    public Page<RoomUserVo> getAdminList(String rid, Integer page, Integer pageSize) {
        // 1. 通过房主用户ID查找房间
        Room room = roomMapper.getByUserId(Long.valueOf(rid));
        if (room == null) {
            return new Page<>(page, pageSize, 0);
        }
        String roomId = room.getId();

        // 2. 分页查询房间管理员
        Page<RoomAdmin> mpPage = new Page<>(page, pageSize);
        QueryWrapper<RoomAdmin> query = new QueryWrapper<>();
        query.eq("room_id", roomId);
        Page<RoomAdmin> result = roomAdminMapper.selectPage(mpPage, query);

        // 3. 组装VO
        List<RoomUserVo> voList = new java.util.ArrayList<>();
        for (RoomAdmin admin : result.getRecords()) {
            RoomUserVo vo = new RoomUserVo();
            vo.setUid(admin.getUserId() != null ? admin.getUserId().toString() : null);
            vo.setRid(roomId);
            vo.setSort(admin.getSort());
            // 查用户信息
            User user = userMapper.selectById(admin.getUserId());
            if (user != null) {
                vo.setNickname(user.getUsername());
                vo.setAvatar(user.getAvatar());
                vo.setDanaId(user.getId() != null ? user.getId().toString() : null); // 假设danaId就是userId
            }
            voList.add(vo);
        }

        // 4. 封装分页对象
        Page<RoomUserVo> voPage = new Page<>(page, pageSize, result.getTotal());
        voPage.setRecords(voList);
        return voPage;
    }

    @Override
    public OnlineListRankUserEntity getOnlineUserByRank(String rid) {
        // 1. 通过房主用户ID查找房间
        Room room = roomMapper.getByUserId(Long.valueOf(rid));
        if (room == null) return null;
        String roomId = room.getId();

        // 2. 查询所有在线用户，按热度分数（hot_score）或进入时间排序
        List<RoomUser> roomUsers = roomUserMapper.selectList(new QueryWrapper<RoomUser>()
                .eq("room_id", roomId)
                .eq("status", 1)
                .eq("is_online", 1)
                .orderByDesc("enter_time")); // 如有 hot_score 字段可改为 .orderByDesc("hot_score")

        List<OnlineListRankUserEntity.OnlineRankUserVO> voList = new java.util.ArrayList<>();
        int rank = 1;
        for (RoomUser ru : roomUsers) {
            OnlineListRankUserEntity.OnlineRankUserVO vo = new OnlineListRankUserEntity.OnlineRankUserVO();
            vo.setRid(roomId);
            vo.setUid(ru.getUserId() != null ? ru.getUserId().toString() : null);
            vo.setRank(String.valueOf(rank));
            // 查用户基础信息
            User user = userMapper.selectById(ru.getUserId());
            if (user != null) {
                vo.setNickname(user.getUsername());
                vo.setAvatar(user.getAvatar());
                // 性别对象
                if (user.getSex() != null) {
                    Map<String, Object> sexMap = new HashMap<>();
                    if (user.getSex() == 1) {
                        sexMap.put("id", 1);
                        sexMap.put("name", "男");
                    } else if (user.getSex() == 2) {
                        sexMap.put("id", 2);
                        sexMap.put("name", "女");
                    } else {
                        sexMap.put("id", 0);
                        sexMap.put("name", "未知");
                    }
                    vo.setSex(sexMap);
                }
                vo.setDanaId(user.getId() != null ? user.getId().toString() : null);
                UserExt userExt = userExtMapper.selectByUserId(user.getId());
                Country country = countryMapper.selectOne(new QueryWrapper<Country>().eq("code", userExt.getCountry()));
                vo.setCountry(country.getName());
                vo.setCountryCode(country.getCode());
            }
            // 财富等级
            UserWealthLevel wealth = userWealthLevelMapper.selectOne(new QueryWrapper<UserWealthLevel>().eq("user_id", ru.getUserId()));
            vo.setWealthLevel(wealth != null ? wealth.getCurrentLevel() : 1);
            // 贵族等级
            UserNoble noble = userNobleMapper.selectOne(new QueryWrapper<UserNoble>().eq("user_id", ru.getUserId()));
            vo.setNobleLevel(noble != null ? noble.getCurrentLevel() : 0);
            // 魅力等级（如有）
            // UserCharmLevel charm = userCharmLevelMapper.selectOne(new QueryWrapper<UserCharmLevel>().eq("user_id", ru.getUserId()));
            // vo.setCharmLevel(charm != null ? charm.getCurrentLevel() : 0);
            // 金币排名/分数
            vo.setCoinrank(String.valueOf(rank));
            Room room1 = roomMapper.getByUserId(user.getId());
            Integer hotScore = room1.getHotScore();
            vo.setScore(hotScore); // 如无 hotScore 字段可用 0
            vo.setRole(ru.getRole());
            voList.add(vo);
            rank++;
        }

        // 3. 查询当前登录用户的榜单信息
        Long currentUserId = UserUtils.getCurrentUserId();
        OnlineListRankUserEntity.OnlineRankUserVO userRank = null;
        int userRankIndex = 1;
        for (RoomUser ru : roomUsers) {
            if (ru.getUserId().equals(currentUserId)) {
                userRank = new OnlineListRankUserEntity.OnlineRankUserVO();
                userRank.setRid(roomId);
                userRank.setUid(ru.getUserId().toString());
                userRank.setRank(String.valueOf(userRankIndex));
                // 查用户基础信息
                User user = userMapper.selectById(ru.getUserId());
                if (user != null) {
                    userRank.setNickname(user.getUsername());
                    userRank.setAvatar(user.getAvatar());
                    if (user.getSex() != null) {
                        Map<String, Object> sexMap = new HashMap<>();
                        if (user.getSex() == 1) {
                            sexMap.put("id", 1);
                            sexMap.put("name", "男");
                        } else if (user.getSex() == 2) {
                            sexMap.put("id", 2);
                            sexMap.put("name", "女");
                        } else {
                            sexMap.put("id", 0);
                            sexMap.put("name", "未知");
                        }
                        userRank.setSex(sexMap);
                    }
                    userRank.setDanaId(user.getId() != null ? user.getId().toString() : null);
                    UserExt userExt = userExtMapper.selectByUserId(user.getId());
                    Country country = countryMapper.selectOne(new QueryWrapper<Country>().eq("code", userExt.getCountry()));
                    userRank.setCountry(country.getName());
                    userRank.setCountryCode(country.getCode());
                }
                // 财富等级
                UserWealthLevel wealth = userWealthLevelMapper.selectOne(new QueryWrapper<UserWealthLevel>().eq("user_id", ru.getUserId()));
                userRank.setWealthLevel(wealth != null ? wealth.getCurrentLevel() : 1);
                // 贵族等级
                UserNoble noble = userNobleMapper.selectOne(new QueryWrapper<UserNoble>().eq("user_id", ru.getUserId()));
                userRank.setNobleLevel(noble != null ? noble.getCurrentLevel() : 0);
                // 金币排名/分数
                userRank.setCoinrank(String.valueOf(userRankIndex));
                Room room1 = roomMapper.getByUserId(user.getId());
                Integer hotScore = room1.getHotScore();
                userRank.setScore(hotScore);
                userRank.setRole(ru.getRole());
                // diff 字段（排名变化差值，暂设为0或空字符串）
                userRank.setDiff("0");
                break;
            }
            userRankIndex++;
        }

        OnlineListRankUserEntity entity = new OnlineListRankUserEntity();
        entity.setList(voList);
        entity.setUserRank(userRank);
        return entity;
    }

    @Override
    public RoomOnlineMainModel getOnlineUserByTime(String ruid, String score) {
        // 1. 通过房主用户ID查找房间
        Room room = roomMapper.getByUserId(Long.valueOf(ruid));
        if (room == null) return null;
        String roomId = room.getId();

        // 2. 查询在线用户，游标分页
        int pageSize = 20;
        QueryWrapper<RoomUser> query = new QueryWrapper<>();
        query.eq("room_id", roomId)
                .eq("status", 1)
                .eq("is_online", 1);
        if (score != null && !score.isEmpty()) {
            // score为时间戳，查小于score的
            query.lt("last_active_time", new java.util.Date(Long.parseLong(score)));
        }
        query.orderByDesc("last_active_time");
        query.last("limit " + pageSize);

        List<RoomUser> roomUsers = roomUserMapper.selectList(query);

        // 3. 查询总在线人数
        Long onlineNum = roomUserMapper.selectCount(new QueryWrapper<RoomUser>()
                .eq("room_id", roomId)
                .eq("status", 1)
                .eq("is_online", 1));

        // 4. 组装VO
        List<RoomOnlineMainModel.RoomOnlineModel> voList = new java.util.ArrayList<>();
        String nextScore = null;
        for (RoomUser ru : roomUsers) {
            RoomOnlineMainModel.RoomOnlineModel vo = new RoomOnlineMainModel.RoomOnlineModel();
            vo.setUid(ru.getUserId() != null ? ru.getUserId().toString() : null);
            vo.setRid(roomId);
            // 查用户基础信息
            User user = userMapper.selectById(ru.getUserId());
            if (user != null) {
                vo.setDanaId(user.getId() != null ? user.getId().toString() : null);
                vo.setNickname(user.getUsername());
                vo.setAvatar(user.getAvatar());
                vo.setSex(user.getSex());
                // 其它字段可补充
            }
            // 财富等级
            UserWealthLevel wealth = userWealthLevelMapper.selectOne(new QueryWrapper<UserWealthLevel>().eq("user_id", ru.getUserId()));
            vo.setWealthLevel(wealth != null ? wealth.getCurrentLevel() : 1);
            // 贵族等级
            UserNoble noble = userNobleMapper.selectOne(new QueryWrapper<UserNoble>().eq("user_id", ru.getUserId()));
            vo.setNobleLevel(noble != null ? noble.getCurrentLevel() : 0);
            // 勋章
            List<UserMedal> medals = userMedalMapper.selectList(new QueryWrapper<UserMedal>().eq("user_id", ru.getUserId()).eq("status", 1));
            List<String> medalList = new java.util.ArrayList<>();
            for (UserMedal m : medals) {
                MedalConfig config = medalConfigMapper.selectById(m.getMedalId());
                if (config != null) medalList.add(config.getName());
            }
            vo.setMedalList(medalList);
            // 称号
            List<UserTitle> titles = userTitleMapper.selectList(new QueryWrapper<UserTitle>().eq("user_id", ru.getUserId()).eq("status", 1));
            List<String> titleList = new java.util.ArrayList<>();
            for (UserTitle t : titles) {
                TitleConfig config = titleConfigMapper.selectById(t.getTitleId());
                if (config != null) titleList.add(config.getName());
            }
            vo.setTitleList(titleList);
            // 头像框
            UserDress avatarFrame = userDressMapper.selectOne(new QueryWrapper<UserDress>().eq("user_id", ru.getUserId()).eq("is_using", 1));
            if (avatarFrame != null) {
                DressConfig dress = dressConfigMapper.selectById(avatarFrame.getDressId());
                if (dress != null) vo.setAvatarFrame(dress.getUrl());
            }
            // 公会
            GuildMember guildMember = guildMemberMapper.selectOne(new QueryWrapper<GuildMember>().eq("user_id", ru.getUserId()).eq("status", 1));
            if (guildMember != null) {
                Guild guild = guildMapper.selectById(guildMember.getGuildId());
                if (guild != null) {
                    vo.setIsGuildMember(true);
                    vo.setAffiliatedGuildName(guild.getName());
                }
            }
            // 黑名单
            RoomBlacklist black = roomBlacklistMapper.selectOne(new QueryWrapper<RoomBlacklist>().eq("room_id", roomId).eq("user_id", ru.getUserId()));
            vo.setIsBlack(black != null);
            // 禁言
            RoomBan ban = roomBanMapper.selectOne(new QueryWrapper<RoomBan>().eq("room_id", roomId).eq("user_id", ru.getUserId()));
            vo.setIsMute(ban != null);
            // 其它字段可补充
            voList.add(vo);
            // 记录下次分页游标
            nextScore = ru.getLastActiveTime() != null ? String.valueOf(ru.getLastActiveTime().getTime()) : null;
        }

        RoomOnlineMainModel result = new RoomOnlineMainModel();
        result.setScore(nextScore);
        result.setNum(onlineNum);
        result.setList(voList);
        return result;
    }

    @Override
    public boolean delForbidUser(String ruid, String tuid) {
        // 1. 通过房主用户ID查找房间
        Room room = roomMapper.getByUserId(Long.valueOf(ruid));
        if (room == null) return false;
        String roomId = room.getId();
        // 2. 删除禁言记录
        int rows = roomBanMapper.delete(new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<com.dana.live.entity.RoomBan>()
                .eq("room_id", roomId)
                .eq("user_id", tuid));
        return rows > 0;
    }

    @Override
    public boolean checkRoomPwd(String rid, String pwd) {
        Room room = roomMapper.getByUserId(Long.valueOf(rid));
        if (room == null) return false;
        return pwd != null && pwd.equals(room.getPassword());
    }

    @Override
    public boolean setPoster(String ruid, String poster) {
        Room room = roomMapper.getByUserId(Long.valueOf(ruid));
        if (room == null) return false;
        room.setCoverUrl(poster);
        room.setUpdateTime(new java.util.Date());
        return roomMapper.updateById(room) > 0;
    }

    @Override
    public RoomMicLabel getWheatLabel() {
        //TODO 获取麦位
        return null;
    }

    @Override
    public boolean saveWheatLabel(String rid, String status, String style_id, String msg) {
        //TODO 定义麦位
        return false;
    }

    @Override
    public boolean isLive() {
        Long userId = UserUtils.getCurrentUserId();
        Room room = roomMapper.getByUserId(userId);
        // 假设 liveStatus=1 表示直播中
        return room != null && room.getLiveStatus() != null && room.getLiveStatus() == 1;
    }

    @Override
    public List<LabelDTO> getLabelList() {
        List<RoomTag> tags = roomTagMapper.selectList(null);
        List<LabelDTO> result = new java.util.ArrayList<>();
        for (RoomTag tag : tags) {
            LabelDTO dto = new LabelDTO();
            dto.setId(tag.getId() != null ? tag.getId().toString() : null);
            dto.setName(tag.getTagName());
            dto.setColor(tag.getColor());
            dto.setPic(tag.getPic());
            dto.setPicSmall(tag.getPicSmall());
            result.add(dto);
        }
        return result;
    }

    @Override
    public RoomListResponse getRoomList(int page, String act, String labelId) {
        QueryWrapper<Room> query = new QueryWrapper<>();
        if (act != null && !act.isEmpty()) {
            query.eq("act", act);
        }
        if (labelId != null && !labelId.isEmpty()) {
            query.like("tag_ids", labelId);
        }
        int pageSize = 20;
        Page<Room> mpPage = new Page<>(page, pageSize);
        IPage<Room> result = roomMapper.selectPage(mpPage, query);
        RoomListResponse response = getRoomListResponse(page, result);
        return response;
    }

    @Override
    public RoomListResponse searchRoom(int page, int pageSize, String key) {
        // 构建查询条件
        QueryWrapper<Room> query = new QueryWrapper<>();

        // 如果有关键词，进行模糊搜索
        if (key != null && !key.trim().isEmpty()) {
            query.and(wrapper -> wrapper
                    .like("room_name", key.trim())
                    .or()
                    .like("title", key.trim())
                    .or()
                    .like("`desc`", key.trim())
                    .or()
                    .like("user_name", key.trim())
            );
        }

        // 只查询正在直播的房间
        query.eq("live_status", 1);

        // 按热度分数倒序排列
        query.orderByDesc("hot_score");

        // 分页查询
        Page<Room> mpPage = new Page<>(page, pageSize);
        IPage<Room> result = roomMapper.selectPage(mpPage, query);

        // 转换为响应对象
        RoomListResponse response = getRoomListResponse(page, result);

        return response;
    }

    @Override
    public RoomListResponse getAllChatRooms(int page, int pageSize, String status, String roomType) {
        QueryWrapper<Room> query = new QueryWrapper<>();
        
        // 根据状态过滤
        if (status != null && !status.trim().isEmpty()) {
            try {
                int statusCode = Integer.parseInt(status.trim());
                query.eq("status", statusCode);
            } catch (NumberFormatException e) {
                // 状态格式错误时查询所有正常状态的房间
                query.eq("status", 1);
            }
        } else {
            // 默认查询正常状态的房间
            query.eq("status", 1);
        }
        
        // 根据房间类型过滤
        if (roomType != null && !roomType.trim().isEmpty()) {
            try {
                int typeCode = Integer.parseInt(roomType.trim());
                query.eq("room_type", typeCode);
            } catch (NumberFormatException e) {
                // 类型格式错误时忽略类型过滤
            }
        }
        
        // 按更新时间倒序排列（最新的在前面）
        query.orderByDesc("update_time");
        
        // 分页查询
        Page<Room> mpPage = new Page<>(page, pageSize);
        IPage<Room> result = roomMapper.selectPage(mpPage, query);
        
        // 转换为响应对象
        RoomListResponse response = getRoomListResponse(page, result);
        
        return response;
    }

    @Override
    public RoomListResponse getHotChatRooms(int page, int pageSize) {
        QueryWrapper<Room> query = new QueryWrapper<>();
        
        // 只查询正常状态的房间
        query.eq("status", 1);
        
        // 按热度分数倒序排列
        query.orderByDesc("hot_score");
        
        // 分页查询
        Page<Room> mpPage = new Page<>(page, pageSize);
        IPage<Room> result = roomMapper.selectPage(mpPage, query);
        
        // 转换为响应对象
        RoomListResponse response = getRoomListResponse(page, result);
        
        return response;
    }

    @Override
    public RoomListResponse getRecommendChatRooms(int page, int pageSize) {
        QueryWrapper<Room> query = new QueryWrapper<>();
        
        // 查询推荐状态的房间
        query.eq("status", 2);
        
        // 按热度分数倒序排列
        query.orderByDesc("hot_score");
        
        // 分页查询
        Page<Room> mpPage = new Page<>(page, pageSize);
        IPage<Room> result = roomMapper.selectPage(mpPage, query);
        
        // 转换为响应对象
        RoomListResponse response = getRoomListResponse(page, result);
        
        return response;
    }

    @Override
    public RoomListResponse getChatRoomsByStatus(int page, int pageSize, Integer liveStatus) {
        QueryWrapper<Room> query = new QueryWrapper<>();
        
        // 只查询正常或推荐状态的房间
        query.in("status", Arrays.asList(1, 2));
        
        // 根据直播状态过滤
        if (liveStatus != null) {
            query.eq("live_status", liveStatus);
        }
        
        // 按在线人数倒序排列
        query.orderByDesc("online_count");
        
        // 分页查询
        Page<Room> mpPage = new Page<>(page, pageSize);
        IPage<Room> result = roomMapper.selectPage(mpPage, query);
        
        // 转换为响应对象
        RoomListResponse response = getRoomListResponse(page, result);
        
        return response;
    }

    @NotNull
    private static RoomListResponse getRoomListResponse(int page, IPage<Room> result) {
        List<RoomDTO> dtoList = new java.util.ArrayList<>();
        for (Room room : result.getRecords()) {
            RoomDTO dto = new RoomDTO();
            dto.setRoomId(room.getId());
            dto.setRoomName(room.getRoomName());
            dto.setHostId(room.getUserId().toString());
            dto.setHostName(room.getUserName());
            dto.setCoverUrl(room.getCoverUrl());
            dto.setOnlineCount(room.getOnlineCount());
            dtoList.add(dto);
        }
        RoomListResponse response = new RoomListResponse();
        response.setRoomList(dtoList);
        response.setPage(page);
        response.setTotalPage((int) result.getTotal());
        return response;
    }
}

