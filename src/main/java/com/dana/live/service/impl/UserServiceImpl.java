package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.entity.*;
import com.dana.live.mapper.*;
import com.dana.live.request.UserInfoRequest;
import com.dana.live.response.UserInfoResponse;
import com.dana.live.service.ImService;
import com.dana.live.service.UserService;
import com.dana.live.utils.DateUtils;
import com.dana.live.utils.UserUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.text.ParseException;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.UUID;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private ImService imService;

    @Autowired
    private RoomMapper roomMapper;

    @Autowired
    private RoomUserMapper roomUserMapper;

    @Autowired
    private ImUserMapper imUserMapper;

    @Autowired
    private UserExtMapper userExtMapper;
    @Autowired
    private CountryMapper countryMapper;

    @Override
    public boolean isNewUser() {
        Long currentUserId = UserUtils.getCurrentUserId();
        User user = userMapper.selectById(currentUserId);
        return user == null || user.getIsNewUser() == 1 || user.getStatus() == 0;
    }

    @Override
    public User getNewUserInfo() {
        Long userId = UserUtils.getCurrentUserId();
        User user = userMapper.selectById(userId);
        if (user == null) {
            user = new User();
            user.setId(userId);
            user.setFirstLoginTime(new Date());
            userMapper.insert(user);
            userId = user.getId();
        }
        imService.initImUser(userId, user.getUsername(), user.getAvatar(), user.getSex());
        insertRoomAndUserRoom(userId);
        return user;
    }

    private void insertRoomAndUserRoom(Long userId) {
        String roomId = UUID.randomUUID().toString().replace("-", "");
        imService.initRoom(roomId, userId, "Public", roomId);
    }

    @Override
    public UserInfoResponse updateUserInfo(UserInfoRequest request) {
        Long userId = UserUtils.getCurrentUserId();
        User user = userMapper.selectById(userId);
        if (user == null) return null;
        if (request.getNickname() != null) user.setUsername(request.getNickname());
        if (request.getHeadImg() != null) user.setAvatar(request.getHeadImg());
        if (request.getSex() != null) user.setSex(Integer.parseInt(request.getSex()));
        if (request.getBirthday() != null) {
            try {
                user.setBirthday(DateUtils.convertToDate(request.getBirthday()));
            } catch (ParseException e) {
                throw new RuntimeException(e);
            }
        }
        user.setStatus(1);
        user.setIsNewUser(0);
        user.setUpdateTime(new Date());
        userMapper.updateById(user);
        UserExt ext = userExtMapper.selectByUserId(userId);
        if (ext == null) {
            ext = new UserExt();
            ext.setUserId(userId);
        }
        if (request.getDesc() != null) ext.setSignature(request.getDesc());
        if (request.getCountry() != null) ext.setCountry(request.getCountry());
        if (ext.getId() == null) {
            userExtMapper.insert(ext);
        } else {
            userExtMapper.updateById(ext);
        }
        updateImUser(user);
        updateRoom(user);

        // Return latest info
        UserInfoResponse resp = new UserInfoResponse();
        resp.setUid(userId);
        resp.setNickname(user.getUsername());
        resp.setAvatar(user.getAvatar());
        resp.setSex(request.getSex());
        resp.setDesc(ext.getSignature());
        resp.setCountry(request.getCountry());
        return resp;
    }

    private void updateRoom(User user) {
        Room room = roomMapper.getByUserId(user.getId());
        if (room == null) {
            return;
        }
        room.setUserName(user.getUsername());
        room.setUpdateTime(new Date());
        roomMapper.updateById(room);
    }

    private void updateImUser(User user) {
        imService.initImUser(user.getId(), user.getUsername(), user.getAvatar(), user.getSex());
    }

    @Override
    public UserInfoResponse getUserInfo() {
        Long userId = UserUtils.getCurrentUserId();
        User user = userMapper.selectById(userId);
        UserExt userExt = userExtMapper.selectByUserId(userId);
        UserInfoResponse resp = new UserInfoResponse();
        resp.setUid(userId);
        resp.setNickname(user.getUsername());
        resp.setAvatar(user.getAvatar());
        resp.setSex(user.getSex().toString());
        resp.setBirthday(user.getBirthday());
        if (userExt != null) {
            resp.setDesc(userExt.getSignature());
            if (userExt.getCountry() != null) {
                Country country = countryMapper.selectOne(new QueryWrapper<Country>().eq("code", userExt.getCountry()));
                resp.setCountry(country.getFlag());
            }
            resp.setCountryCode(userExt.getCountry());
        }
        return resp;
    }

    @Transactional
    @Override
    public Boolean deleteUser(String userId) {
        // 1. Logical delete user
        User user = new User();
        user.setId(Long.parseLong(userId));
        user.setStatus(0); // 0-deleted
        int userRows = userMapper.updateById(user);

        // 2. Delete user relationships (follow, fans)
        /*int relRows = relationshipMapper.delete(
                new QueryWrapper<UserRelationship>()
                        .eq("user_id", userId)
                        .or()
                        .eq("target_user_id", userId)
        );*/

        // 3. Other related data processing (such as posts, comments, etc.)
        // ...

        // Return whether any user was logically deleted
        ImUser imUser = imUserMapper.selectByUserId(Long.parseLong(userId));
        if (imUser != null) {
            imUser.setStatus(0);
            imUserMapper.updateById(imUser);
        }

        Room room = roomMapper.getByUserId(Long.parseLong(userId));
        roomMapper.deleteById(room);

        RoomUser roomUser = roomUserMapper.selectOne(new QueryWrapper<RoomUser>().eq("user_id", Long.parseLong(userId)).eq("room_id", room.getId()));
        roomUserMapper.deleteById(roomUser);
        return userRows > 0;
    }

    @Override
    public UserInfoResponse setUserInfo(UserInfoRequest request) {
        return updateUserInfo(request);
    }

    @Override
    public boolean revokeCancel(String account) {
        // 1. Query user (support phone/email/username as needed)
        User user = userMapper.findByAccount(account);
        if (user == null) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "User does not exist");
        }
        // 2. Check if status is 'pending cancellation'
        if (user.getStatus() != 2) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "The account is not in cancellation pending status, cannot revoke");
        }
        // 3. Restore to normal status
        user.setStatus(1);
        user.setCancelApplyTime(null); // Clear cancellation apply time
        userMapper.updateById(user);
        return true;
    }

    @Override
    public List<User> search(String keyword, String type, Integer page, Integer pageSize) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return Collections.emptyList();
        }
        if (page == null || page < 1) page = 1;
        if (pageSize == null || pageSize < 1) pageSize = 10;
        QueryWrapper<User> query = new QueryWrapper<>();
        // 支持多种类型搜索
        if (type == null || type.isEmpty() || "username".equalsIgnoreCase(type)) {
            query.like("username", keyword);
        } else if ("id".equalsIgnoreCase(type)) {
            query.eq("id", keyword);
        } else if ("phone".equalsIgnoreCase(type)) {
            query.like("phone", keyword);
        } else if ("email".equalsIgnoreCase(type)) {
            query.like("email", keyword);
        } else {
            // 默认按用户名模糊查
            query.like("username", keyword);
        }
        // 分页
        int offset = (page - 1) * pageSize;
        query.last("limit " + offset + "," + pageSize);
        List<User> users = userMapper.selectList(query);
        return users == null ? Collections.emptyList() : users;
    }
}
