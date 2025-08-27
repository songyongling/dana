package com.dana.live.service;

import com.dana.live.entity.User;
import com.dana.live.request.UserInfoRequest;
import com.dana.live.response.UserInfoResponse;

import java.util.List;

public interface UserService {
    boolean isNewUser();
    User getNewUserInfo();
    UserInfoResponse updateUserInfo(UserInfoRequest user);
    UserInfoResponse getUserInfo();

    Boolean deleteUser(String userId);

    UserInfoResponse setUserInfo(UserInfoRequest request);

    boolean revokeCancel(String account);

    List<User> search(String keyword, String type, Integer page, Integer pageSize);
}