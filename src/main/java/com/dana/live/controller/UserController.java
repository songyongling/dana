package com.dana.live.controller;

import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.dana.live.common.ErrorCode;
import com.dana.live.common.Result;
import com.dana.live.dto.*;
import com.dana.live.entity.User;
import com.dana.live.entity.UserAlbum;
import com.dana.live.entity.UserRelationshipConfig;
import com.dana.live.request.UserInfoRequest;
import com.dana.live.response.UserAlbumResponse;
import com.dana.live.response.UserInfoResponse;
import com.dana.live.service.*;
import com.dana.live.vo.OtherInfoVO;
import com.dana.live.vo.UserRelationVO;
import com.dana.live.vo.UserRelationshipConfigVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.CollectionUtils;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/v1/account/user")
public class UserController {

    @Autowired
    private UserService userService;

    @Autowired
    private UserTagService userTagService;

    @Autowired
    private RoomRecommendService recommendService;

    @Autowired
    private RoomUserService roomUserService;

    @Autowired
    private RoomUserDetailService roomUserDetailService;

    @Autowired
    private UserAlbumService userAlbumService;

    @Autowired
    private UserRelationshipService relationshipService;

    /**
     * 判断用户是否为新用户（根据用户ID）
     */
    @PostMapping("/isNewUser")
    public Result<Map<String, Integer>> isNewUser() {
        boolean isNew = userService.isNewUser();
        Map<String, Integer> result = new HashMap<>();
        result.put("status", isNew ? 1 : 0);
        return Result.success(result);
    }

    /**
     * 获取新用户信息（可能包含初始化数据）
     */
    @GetMapping("/getNewUser")
    public Result<User> getNewUser() {
        User user = userService.getNewUserInfo();
        return Result.success(user);
    }

    /**
     * 设置用户信息
     */
    @PostMapping("/setUserInfo")
    public Result<Boolean> setUserInfo(@RequestBody UserInfoRequest request) {
        UserInfoResponse userInfo = userService.setUserInfo(request);
        if (userInfo == null) {
            return Result.success(Boolean.FALSE);
        }
        return Result.success(Boolean.TRUE);
    }

    /**
     * 获取用户信息
     */
    @GetMapping("/getUserInfo")
    public Result<UserInfoResponse> getUserInfo() {
        UserInfoResponse user = userService.getUserInfo();
        return Result.success(user);
    }

    /**
     * 更新用户信息
     *
     * @return 更新结果
     */
    @PostMapping("/updateUserInfo")
    public Result<Boolean> updateUserInfo(@RequestBody UserInfoRequest request) {
        // 业务逻辑：更新用户信息
        UserInfoResponse userInfo = userService.updateUserInfo(request);
        if (userInfo == null) {
            return Result.success(Boolean.FALSE);
        }
        return Result.success(Boolean.TRUE);
    }

    /**
     * 查询所有标签列表
     */
    @GetMapping("/getTags")
    public Result<List<TagDTO>> getTags() {
        List<TagDTO> tags = userTagService.getAllTags();
        return Result.success(tags);
    }

    /**
     * 查询当前用户标签列表
     */
    @GetMapping("/getUserTags")
    public Result<List<TagDTO>> getUserTags() {
        List<TagDTO> userTags = userTagService.getUserTags();
        return Result.success(userTags);
    }

    /**
     * 编辑用户标签
     */
    @PostMapping("/updateUserTag")
    public Result<?> updateUserTag(@RequestBody UpdateUserTagRequestDTO request) {
        // 参数校验
        if (StringUtils.isBlank(request.getUserId()) || CollectionUtils.isEmpty(request.getTagIds())) {
            return Result.error(ErrorCode.PARAM_ERROR, "用户ID和标签列表不能为空");
        }

        userTagService.updateUserTags(request);
        return Result.success();
    }

    /**
     * 房间引导推荐
     */
    @GetMapping("/homePageRec")
    public Result<List<RoomDTO>> homePageRec(
            @RequestParam(required = false) String userId, // 可选，用于个性化推荐
            @RequestParam(defaultValue = "10") int limit) { // 推荐数量，默认10个
        List<RoomDTO> rooms = recommendService.getHomePageRecommend(userId, limit);
        return Result.success(rooms);
    }

    /**
     * 房间资料卡查询
     *
     * @param roomId 房间ID
     * @param userId 用户ID（查询该用户在房间中的资料）
     * @return 用户在房间中的资料信息
     */
    @GetMapping("/getRoomUser")
    public Result<OtherInfoVO> getRoomUser(
            @RequestParam("rid") String roomId,
            @RequestParam("uid") String userId) {
        OtherInfoVO userInfo = roomUserService.getRoomUserInfo(roomId, userId);
        return Result.success(userInfo);
    }

    /**
     * 用户资料详情页
     */
    @PostMapping("/getRoomUserDetail")
    public Result<RoomUserDetailDTO> getRoomUserDetail(
            @RequestParam("tuid") String tuid) {
        RoomUserDetailDTO detail = roomUserDetailService.getRoomUserDetail(tuid);
        return Result.success(detail);
    }

    /**
     * 查询我的照片墙
     */
    @GetMapping("/getImgs")
    public Result<List<UserAlbumResponse>> getImgs() {
        List<UserAlbumResponse> album = userAlbumService.getAlbum();
        return Result.success(album);
    }

    /**
     * 照片墙新增
     */
    @PostMapping("/addImgs")
    public Result<UserAlbum> addImgs(@RequestBody AlbumAddRequestDTO request) {
        // 参数校验
        if (StringUtils.isBlank(request.getUserId()) || StringUtils.isBlank(request.getImageUrl())) {
            return Result.error(ErrorCode.PARAM_ERROR, "用户ID和图片URL不能为空");
        }

        UserAlbum album = userAlbumService.addAlbum(request);
        return Result.success(album);
    }

    /**
     * 照片墙删除
     */
    @DeleteMapping("/delImgs")
    public Result<Void> delImgs(@RequestParam String id, @RequestParam String userId) {
        // 参数校验
        if (StringUtils.isBlank(id) || StringUtils.isBlank(userId)) {
            return Result.error(ErrorCode.PARAM_ERROR, "照片ID和用户ID不能为空");
        }

        userAlbumService.deleteAlbum(id, userId);
        return Result.success();
    }

    /**
     * 照片墙修改排序
     */
    @PostMapping("/updateImgs")
    public Result<?> updateImgs(@RequestBody AlbumUpdateRequestDTO request) {
        // 参数校验
        if (StringUtils.isBlank(request.getId()) || request.getSortOrder() == null) {
            return Result.error(ErrorCode.PARAM_ERROR, "照片ID和排序序号不能为空");
        }

        userAlbumService.updateAlbumSort(request);
        return Result.success();
    }

    /**
     * 获取用户契约关系配置
     * 对应 RequestApi.contractSettingList
     */
    @GetMapping("/getRelationshipConfig")
    public Result<UserRelationshipConfigVO> getRelationshipConfig(@RequestParam String userId) {
        UserRelationshipConfigVO config = relationshipService.getRelationshipConfig(userId);
        return Result.success(config);
    }

    /**
     * 设置用户契约关系开关
     * 对应 RequestApi.contractSetting
     */
    @PostMapping("/setRelationshipConfig")
    public Result<?> setRelationshipConfig(@RequestBody UserRelationshipConfig request) {
        relationshipService.setRelationshipConfig(request);
        return Result.success();
    }


    /**
     * 关系榜
     * 对应 RequestApi.relationList
     */
    @GetMapping("/relationshipRank")
    public Result<List<UserRelationVO>> relationshipRank(
            @RequestParam String userId,
            @RequestParam(defaultValue = "10") Integer limit) {

        List<UserRelationVO> rankList = relationshipService.getRelationshipRank(userId, limit);
        return Result.success(rankList);
    }

    /**
     * 撤销注销
     *
     * @param account
     * @return
     */
    @PostMapping("/revokeCancel")
    public Result<Boolean> revokeCancel(@RequestParam(name = "account") String account) {
        if (StringUtils.isBlank(account)) {
            return Result.error(ErrorCode.PARAM_ERROR, "账号不能为空");
        }
        boolean success = userService.revokeCancel(account);
        return Result.success(success);
    }

    @GetMapping("/search")
    public Result<List<User>> search(@RequestParam String keyword,
                                     @RequestParam String type,
                                     @RequestParam Integer page,
                                     @RequestParam(defaultValue = "10") Integer pageSize) {
        List<User> userList = userService.search(keyword, type, page, pageSize);
        return Result.success(userList);
    }
}