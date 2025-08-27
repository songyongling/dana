package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.*;
import com.dana.live.mapper.*;
import com.dana.live.service.RankService;
import com.dana.live.vo.RankListEntity;
import com.dana.live.vo.RankTop3Vo;
import com.dana.live.vo.UserInfoOfRank;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class RankServiceImpl implements RankService {
    @Autowired
    private UserWealthLevelMapper userWealthLevelMapper;
    @Autowired
    private UserNobleMapper userNobleMapper;
    @Autowired
    private GiftRecordMapper giftRecordMapper;
    @Autowired
    private UserMapper userMapper;
    @Autowired
    private RoomMapper roomMapper;

    @Override
    public RankListEntity getRankList(Integer rankType, Integer timeType, Integer pageSize, Integer pageNum) {
        // rankType: 1-财富榜 2-贵族榜
        // timeType: 1-日 2-周 3-月
        RankListEntity entity = new RankListEntity();
        RankListEntity.ListClass listClass = new RankListEntity.ListClass();
        if (rankType == null) rankType = 1;
        if (timeType == null) timeType = 1;
        if (pageSize == null) pageSize = 20;
        if (pageNum == null) pageNum = 1;
        List<RankListEntity.Day> dayList = new ArrayList<>();
        if (rankType == 1) { // 财富榜
            // 按current_wealth降序
            List<UserWealthLevel> wealthList = userWealthLevelMapper.selectList(null);
            List<UserWealthLevel> sorted = wealthList.stream()
                    .sorted(Comparator.comparingLong(UserWealthLevel::getCurrentWealth).reversed())
                    .skip((long) (pageNum - 1) * pageSize)
                    .limit(pageSize)
                    .collect(Collectors.toList());
            List<Long> userIds = sorted.stream().map(u -> Long.valueOf(u.getUserId())).collect(Collectors.toList());
            Map<Long, User> userMap = userIds.isEmpty() ? Collections.emptyMap() : userMapper.selectBatchIds(userIds).stream().collect(Collectors.toMap(User::getId, u -> u));
            int rank = 1 + (pageNum - 1) * pageSize;
            for (UserWealthLevel uwl : sorted) {
                User user = userMap.get(Long.valueOf(uwl.getUserId()));
                if (user == null) continue;
                RankListEntity.Day d = new RankListEntity.Day();
                d.setUid(String.valueOf(user.getId()));
                d.setAvatar(user.getAvatar());
                d.setNickname(user.getUsername());
                d.setSex("0"); // 如有性别字段可补充
                d.setRank(String.valueOf(rank++));
                d.setCoinrank(String.valueOf(uwl.getCurrentWealth()));
                d.setGap("");
                d.setNobleLevel("");
                dayList.add(d);
            }
            if (timeType == 1) listClass.setDay(dayList);
            else if (timeType == 2) listClass.setWeek(dayList);
            else if (timeType == 3) listClass.setMonth(dayList);
        } else if (rankType == 2) { // 贵族榜
            List<UserNoble> nobleList = userNobleMapper.selectList(null);
            List<UserNoble> sorted = nobleList.stream()
                    .sorted(Comparator.comparingInt(UserNoble::getCurrentLevel).reversed())
                    .skip((long) (pageNum - 1) * pageSize)
                    .limit(pageSize)
                    .collect(Collectors.toList());
            List<Long> userIds = sorted.stream().map(u -> Long.valueOf(u.getUserId())).collect(Collectors.toList());
            Map<Long, User> userMap = userIds.isEmpty() ? Collections.emptyMap() : userMapper.selectBatchIds(userIds).stream().collect(Collectors.toMap(User::getId, u -> u));
            int rank = 1 + (pageNum - 1) * pageSize;
            for (UserNoble un : sorted) {
                User user = userMap.get(Long.valueOf(un.getUserId()));
                if (user == null) continue;
                RankListEntity.Day d = new RankListEntity.Day();
                d.setUid(String.valueOf(user.getId()));
                d.setAvatar(user.getAvatar());
                d.setNickname(user.getUsername());
                d.setSex("0");
                d.setRank(String.valueOf(rank++));
                d.setCoinrank(String.valueOf(un.getCurrentLevel()));
                d.setGap("");
                d.setNobleLevel(String.valueOf(un.getCurrentLevel()));
                dayList.add(d);
            }
            if (timeType == 1) listClass.setDay(dayList);
            else if (timeType == 2) listClass.setWeek(dayList);
            else if (timeType == 3) listClass.setMonth(dayList);
        }
        entity.setList(listClass);
        return entity;
    }

    @Override
    public RankListEntity getGuardList(Integer timeType, Integer pageSize, Integer pageNum) {
        // 守护榜按送礼登记统计
        // timeType: 1-日 2-周 3-月
        RankListEntity entity = new RankListEntity();
        RankListEntity.ListClass listClass = new RankListEntity.ListClass();
        if (timeType == null) timeType = 1;
        if (pageSize == null) pageSize = 20;
        if (pageNum == null) pageNum = 1;
        List<RankListEntity.Day> dayList = new ArrayList<>();
        // 这里只做简单实现：统计所有用户送礼总额，按总额降序
        // 实际可根据送礼记录的create_time做时间过滤
        List<GiftRecord> allRecords = giftRecordMapper.selectList(null);
        Map<String, Long> guardMap = allRecords.stream()
                .collect(Collectors.groupingBy(GiftRecord::getSenderId, Collectors.summingLong(GiftRecord::getTotalCost)));
        List<Map.Entry<String, Long>> guardList = guardMap.entrySet().stream()
                .sorted(Map.Entry.<String, Long>comparingByValue().reversed())
                .skip((long) (pageNum - 1) * pageSize)
                .limit(pageSize)
                .collect(Collectors.toList());
        List<Long> userIds = guardList.stream().map(e -> Long.valueOf(e.getKey())).collect(Collectors.toList());
        Map<Long, User> userMap = userIds.isEmpty() ? Collections.emptyMap() : userMapper.selectBatchIds(userIds).stream().collect(Collectors.toMap(User::getId, u -> u));
        int rank = 1 + (pageNum - 1) * pageSize;
        for (Map.Entry<String, Long> entry : guardList) {
            User user = userMap.get(Long.valueOf(entry.getKey()));
            if (user == null) continue;
            RankListEntity.Day d = new RankListEntity.Day();
            d.setUid(String.valueOf(user.getId()));
            d.setAvatar(user.getAvatar());
            d.setNickname(user.getUsername());
            d.setSex("0");
            d.setRank(String.valueOf(rank++));
            d.setCoinrank(String.valueOf(entry.getValue()));
            d.setGap("");
            d.setNobleLevel("");
            dayList.add(d);
        }
        if (timeType == 1) listClass.setDay(dayList);
        else if (timeType == 2) listClass.setWeek(dayList);
        else if (timeType == 3) listClass.setMonth(dayList);
        entity.setList(listClass);
        return entity;
    }

    @Override
    public Integer getRoomWealthOfDay(String roomId) {
        // 获取今日0点
        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.HOUR_OF_DAY, 0);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        Date start = cal.getTime();
        Date end = new Date();
        // 查询该房间今日所有送礼记录
        List<GiftRecord> records = giftRecordMapper.selectList(null).stream()
                .filter(r -> Objects.equals(r.getReceiverId(), roomId)
                        && r.getCreateTime() != null
                        && !r.getCreateTime().before(start)
                        && !r.getCreateTime().after(end))
                .collect(Collectors.toList());
        // 统计总额
        long total = records.stream().mapToLong(GiftRecord::getTotalCost).sum();
        return (int) total;
    }

    @Override
    public RankTop3Vo getRankTop3() {
        RankTop3Vo vo = new RankTop3Vo();
        // 房间榜前三: 开房间的人收到金币价值
        List<Map<String, Object>> top3UserRooms = giftRecordMapper.getTop3ReceiverRoomRanking();
        if (!top3UserRooms.isEmpty()) {
            List<UserInfoOfRank> room = new ArrayList<>();
            int rank = 1;
            for (Map<String, Object> map : top3UserRooms) {
                Long receiverId = Long.parseLong((String) map.get("receiver_id"));
                User user = userMapper.selectById(receiverId);
                UserInfoOfRank info = new UserInfoOfRank();
                info.userId = String.valueOf(user.getId());
                info.nickName = user.getUsername();
                info.avatar = user.getAvatar();
                UserWealthLevel uwl = userWealthLevelMapper.selectOne(new QueryWrapper<UserWealthLevel>().eq("user_id", receiverId));
                info.rankVal = uwl.getCurrentWealth() == null ? 0 : uwl.getCurrentWealth().intValue();
                info.rankIndex = rank++;
                info.wealthLv = uwl.getCurrentLevel();
                room.add(info);

            }
            vo.setCharm(room);
        }
        // 魅力榜前三: 收到礼物的人金币价值
        List<Map<String, Object>> top3UserGiftRecords = giftRecordMapper.getTop3RoomRanking();
        if (!top3UserGiftRecords.isEmpty()) {
            List<UserInfoOfRank> charm = new ArrayList<>();
            int rank = 1;
            for (Map<String, Object> map : top3UserGiftRecords) {
                Long receiverId = Long.parseLong((String) map.get("receiver_id"));
                User user = userMapper.selectById(receiverId);
                UserInfoOfRank info = new UserInfoOfRank();
                info.userId = String.valueOf(user.getId());
                info.nickName = user.getUsername();
                info.avatar = user.getAvatar();
                UserWealthLevel uwl = userWealthLevelMapper.selectOne(new QueryWrapper<UserWealthLevel>().eq("user_id", receiverId));
                info.rankVal = uwl.getCurrentWealth() == null ? 0 : uwl.getCurrentWealth().intValue();
                info.rankIndex = rank++;
                info.wealthLv = uwl.getCurrentLevel();
                charm.add(info);
                // 处理数据...
            }
            vo.setCharm(charm);
        }
        // 财富榜Top3
        List<UserWealthLevel> wealthList = userWealthLevelMapper.selectTop3WealthLevels();
        if (!wealthList.isEmpty()) {
            List<UserInfoOfRank> wealth = new ArrayList<>();
            int rank = 1;
            for (UserWealthLevel uwl : wealthList) {
                Long userId = uwl.getUserId();
                User user = userMapper.selectById(userId);
                if (user == null) continue;
                UserInfoOfRank info = new UserInfoOfRank();
                info.userId = String.valueOf(user.getId());
                info.nickName = user.getUsername();
                info.avatar = user.getAvatar();
                info.rankVal = uwl.getCurrentWealth() == null ? 0 : uwl.getCurrentWealth().intValue();
                info.rankIndex = rank++;
                info.wealthLv = uwl.getCurrentLevel();
                // 其它字段如danaId/sex/country可后续补充
                wealth.add(info);
            }
            vo.setWealth(wealth);
        }
        return vo;
    }

    @Override
    public List<UserInfoOfRank> getWealthRankByDay(String rid, int limit) {
        // 今日0点
        Date start = getStartOfDay(new Date());
        Date end = new Date();
        return getWealthRankByTimeRange(start, end, limit);
    }

    @Override
    public List<UserInfoOfRank> getWealthRankByWeek(String rid, int limit) {
        // 本周一0点
        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.DAY_OF_WEEK, cal.getFirstDayOfWeek());
        cal.set(Calendar.HOUR_OF_DAY, 0);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        Date start = cal.getTime();
        Date end = new Date();
        return getWealthRankByTimeRange(start, end, limit);
    }

    @Override
    public List<UserInfoOfRank> getWealthRankByMonth(String rid, int limit) {
        // 本月1号0点
        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.DAY_OF_MONTH, 1);
        cal.set(Calendar.HOUR_OF_DAY, 0);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        Date start = cal.getTime();
        Date end = new Date();
        return getWealthRankByTimeRange(start, end, limit);
    }

    private List<UserInfoOfRank> getWealthRankByTimeRange(Date start, Date end, int limit) {
        // 统计所有用户在时间区间内送礼总额，按总额降序
        List<GiftRecord> records = giftRecordMapper.selectList(null).stream()
                .filter(r -> r.getCreateTime() != null && !r.getCreateTime().before(start) && !r.getCreateTime().after(end))
                .collect(Collectors.toList());
        Map<String, Long> userTotal = records.stream().collect(Collectors.groupingBy(GiftRecord::getSenderId, Collectors.summingLong(GiftRecord::getTotalCost)));
        List<Map.Entry<String, Long>> sorted = userTotal.entrySet().stream()
                .sorted(Map.Entry.<String, Long>comparingByValue().reversed())
                .limit(limit)
                .collect(Collectors.toList());
        List<Long> userIds = sorted.stream().map(e -> Long.valueOf(e.getKey())).collect(Collectors.toList());
        Map<Long, User> userMap = userIds.isEmpty() ? Collections.emptyMap() : userMapper.selectBatchIds(userIds).stream().collect(Collectors.toMap(User::getId, u -> u));
        List<UserInfoOfRank> result = new ArrayList<>();
        int rank = 1;
        for (Map.Entry<String, Long> entry : sorted) {
            User user = userMap.get(Long.valueOf(entry.getKey()));
            if (user == null) continue;
            UserInfoOfRank info = new UserInfoOfRank();
            info.userId = String.valueOf(user.getId());
            info.nickName = user.getUsername();
            info.avatar = user.getAvatar();
            info.rankVal = entry.getValue() == null ? 0 : entry.getValue().intValue();
            info.rankIndex = rank++;
            result.add(info);
        }
        return result;
    }

    @Override
    public List<UserInfoOfRank> getCharmRankByDay(String rid, int limit) {
        Date start = getStartOfDay(new Date());
        Date end = new Date();
        return getCharmRankByTimeRange(start, end, limit);
    }

    @Override
    public List<UserInfoOfRank> getCharmRankByWeek(String rid, int limit) {
        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.DAY_OF_WEEK, cal.getFirstDayOfWeek());
        cal.set(Calendar.HOUR_OF_DAY, 0);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        Date start = cal.getTime();
        Date end = new Date();
        return getCharmRankByTimeRange(start, end, limit);
    }

    @Override
    public List<UserInfoOfRank> getCharmRankByMonth(String rid, int limit) {
        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.DAY_OF_MONTH, 1);
        cal.set(Calendar.HOUR_OF_DAY, 0);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        Date start = cal.getTime();
        Date end = new Date();
        return getCharmRankByTimeRange(start, end, limit);
    }

    private List<UserInfoOfRank> getCharmRankByTimeRange(Date start, Date end, int limit) {
        // 统计所有用户在时间区间内收到礼物总价值，按总价值降序
        List<GiftRecord> records = giftRecordMapper.selectList(null).stream()
                .filter(r -> r.getCreateTime() != null && !r.getCreateTime().before(start) && !r.getCreateTime().after(end))
                .collect(Collectors.toList());
        Map<String, Long> userTotal = records.stream().collect(Collectors.groupingBy(GiftRecord::getReceiverId, Collectors.summingLong(GiftRecord::getTotalCost)));
        List<Map.Entry<String, Long>> sorted = userTotal.entrySet().stream()
                .sorted(Map.Entry.<String, Long>comparingByValue().reversed())
                .limit(limit)
                .collect(Collectors.toList());
        List<Long> userIds = sorted.stream().map(e -> Long.valueOf(e.getKey())).collect(Collectors.toList());
        Map<Long, User> userMap = userIds.isEmpty() ? Collections.emptyMap() : userMapper.selectBatchIds(userIds).stream().collect(Collectors.toMap(User::getId, u -> u));
        List<UserInfoOfRank> result = new ArrayList<>();
        int rank = 1;
        for (Map.Entry<String, Long> entry : sorted) {
            User user = userMap.get(Long.valueOf(entry.getKey()));
            if (user == null) continue;
            UserInfoOfRank info = new UserInfoOfRank();
            info.userId = String.valueOf(user.getId());
            info.nickName = user.getUsername();
            info.avatar = user.getAvatar();
            info.rankVal = entry.getValue() == null ? 0 : entry.getValue().intValue();
            info.rankIndex = rank++;
            // 其它字段如danaId/sex/country可后续补充
            result.add(info);
        }
        return result;
    }

    @Override
    public List<UserInfoOfRank> getRoomRankByDay(String rid, int limit) {
        Date start = getStartOfDay(new Date());
        Date end = new Date();
        return getRoomRankByTimeRange(rid, start, end, limit);
    }

    @Override
    public List<UserInfoOfRank> getRoomRankByWeek(String rid, int limit) {
        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.DAY_OF_WEEK, cal.getFirstDayOfWeek());
        cal.set(Calendar.HOUR_OF_DAY, 0);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        Date start = cal.getTime();
        Date end = new Date();
        return getRoomRankByTimeRange(rid, start, end, limit);
    }

    @Override
    public List<UserInfoOfRank> getRoomRankByMonth(String rid, int limit) {
        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.DAY_OF_MONTH, 1);
        cal.set(Calendar.HOUR_OF_DAY, 0);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        Date start = cal.getTime();
        Date end = new Date();
        return getRoomRankByTimeRange(rid, start, end, limit);
    }

    private List<UserInfoOfRank> getRoomRankByTimeRange(String rid, Date start, Date end, int limit) {
        List<GiftRecord> records = giftRecordMapper.selectList(null).stream()
                .filter(r -> Objects.equals(r.getReceiverId(), rid) && r.getCreateTime() != null && !r.getCreateTime().before(start) && !r.getCreateTime().after(end))
                .collect(Collectors.toList());
        Map<String, Long> userTotal = records.stream().collect(Collectors.groupingBy(GiftRecord::getSenderId, Collectors.summingLong(GiftRecord::getTotalCost)));
        List<Map.Entry<String, Long>> sorted = userTotal.entrySet().stream()
                .sorted(Map.Entry.<String, Long>comparingByValue().reversed())
                .limit(limit)
                .collect(Collectors.toList());
        List<Long> userIds = sorted.stream().map(e -> Long.valueOf(e.getKey())).collect(Collectors.toList());
        Map<Long, User> userMap = userIds.isEmpty() ? Collections.emptyMap() : userMapper.selectBatchIds(userIds).stream().collect(Collectors.toMap(User::getId, u -> u));
        List<UserInfoOfRank> result = new ArrayList<>();
        int rank = 1;
        for (Map.Entry<String, Long> entry : sorted) {
            User user = userMap.get(Long.valueOf(entry.getKey()));
            if (user == null) continue;
            UserInfoOfRank info = new UserInfoOfRank();
            info.userId = String.valueOf(user.getId());
            info.nickName = user.getUsername();
            info.avatar = user.getAvatar();
            info.rankVal = entry.getValue() == null ? 0 : entry.getValue().intValue();
            info.rankIndex = rank++;
            result.add(info);
        }
        return result;
    }

    private Date getStartOfDay(Date date) {
        Calendar cal = Calendar.getInstance();
        cal.setTime(date);
        cal.set(Calendar.HOUR_OF_DAY, 0);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        return cal.getTime();
    }
} 